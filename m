From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] dawarich: 1.7.5 -> 1.7.11
Date: Mon, 08 Jun 2026 00:09:59 +0000
Message-ID: <528929.c4644519310@nixpkgs.nixlore.dev>
In-Reply-To: <528929@nixpkgs.nixlore.dev>
References: <528929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528929#issuecomment-4644519310
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds I'm honestly not sure, upstream seems to have a terrible track record of using semver (the entire project seems very vibe coded).

I think the main breaking changes are:
- Prometheus/monitoring changes in https://github.com/Freika/dawarich/releases/tag/1.7.7
- Behavior change of `ALLOW_EMAIL_PASSWORD_REGISTRATION` in https://github.com/Freika/dawarich/releases/tag/1.7.8
- The "Places backfill (irreversible)" part in https://github.com/Freika/dawarich/releases/tag/1.7.8, but which I don't think it's very actionable anyway

The "Run after deploy (both safe to re-run):" commands in https://github.com/Freika/dawarich/releases/tag/1.7.9 seem more like a "nice to do" rather than a requirement (and I doubt anyone in November will read those release notes and run them).

I'm not sure if these are enough to prevent a backport.
Frankly I'm a bit skeptical about the security posture of this project, so I would prefer to stay on the latest version to avoid shipping a potentially insecure version. But I'm fine not backporting this if you think these are significant enough breaking changes.

cc @hesiod
