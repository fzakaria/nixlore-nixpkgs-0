From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jellyfin: Add more lockdown options
Date: Thu, 25 Dec 2025 16:24:50 +0000
Message-ID: <469282.c3691581727@nixpkgs.nixlore.dev>
In-Reply-To: <469282@nixpkgs.nixlore.dev>
References: <469282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469282#issuecomment-3691581727
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RavingGrob I've been adding media to my libraries with this enabled (and searching for it immediately afterwards works fine), I see this in my logs (just tried with something new now):

```
jellyfin[2261]: [15:51:54] [INF] [96] Emby.Server.Implementations.IO.LibraryMonitor: movies (/srv/movies) will be refreshed.
```

The test suite also adds a video to the collection: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/jellyfin.nix#L216-L238 .

@minijackson I can look into that but... I don't get the impression that many people use Jellyfin without Docker (where of course, systemd is irrelevant). That packaging repo doesn't seem to be used in their CI tests (which only seems to run [what looks like .NET unittests](https://github.com/jellyfin/jellyfin/actions/runs/20483119695/job/58860227182)) - nor does it looks like there's an [attempt to run Jellyfin in that repo](https://github.com/jellyfin/jellyfin-packaging/blob/master/.github/workflows/release-build.yaml).

Curiously, it might be more worthwhile to stick a `flake.nix` in the main Jellyfin repo and add something like the test we have here.
