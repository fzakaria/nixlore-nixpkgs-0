From: "bphenriques" <bphenriques@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] romm: init at 5.1.0; nixos/romm: init
Date: Tue, 18 Aug 2026 09:25:50 +0000
Message-ID: <547607.c5326242668@nixpkgs.nixlore.dev>
In-Reply-To: <547607@nixpkgs.nixlore.dev>
References: <547607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547607#issuecomment-5326242668
X-GitHub-Login: bphenriques
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

👋 ScreenScraper stopped authenticating after I moved RomM from the upstream container to `services.romm` (same 5.1.0 version and credentials):

```
ERROR [RomM][screenscraper] 403, message='Forbidden', url='https://api.screenscraper.fr/api2/jeuInfos.php?...'
ERROR [RomM][scan] ... 401: Invalid ScreenScraper credentials
```

The error is misleading as RomM is sending *developer* (application) credentials **alongside** the user ones on every request. The nixpkgs package builds from source therefore those credentials are empty. Upstream supplies them at image build time from CI secrets.

```python
# backend/adapters/services/screenscraper.py
"devid": SCREENSCRAPER_DEV_ID or "",
"devpassword": ...,
"softname": "romm",
```

```dockerfile
# docker/Dockerfile
ARG SCREENSCRAPER_DEV_ID
ENV SCREENSCRAPER_DEV_ID=${SCREENSCRAPER_DEV_ID}
# "injected at build time from CI secrets. Kept out of the source tree;
#  empty when not supplied at build."
```

I tested my own personal account but passing my own account but the service returns 403 (`Erreur de login`).

Workarounds afaik:
1. Register a developer account with ScreenScraper and pass both pairs through `environmentFile` (to prevent world-readable secrets).
2. Reuse the credentials provided in the image itself (one can inspect the image).

Both lead to setting the following env variables:
```
SCREENSCRAPER_DEV_ID=...
SCREENSCRAPER_DEV_PASSWORD=...
```

Confirmed working on my setup.

cc @gantoine (RomM upstream), is supplying your own ScreenScraper dev credentials the expected path for non-container installs, or is there something the packaging should be doing instead?

Also cc package maintainers @DenzoNL @06kellyjac
