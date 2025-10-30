From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uptime-kuma: 1.23.16 -> 2.0.2
Date: Thu, 30 Oct 2025 12:30:19 +0000
Message-ID: <455928.c3467760785@nixpkgs.nixlore.dev>
In-Reply-To: <455928@nixpkgs.nixlore.dev>
References: <455928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455928#issuecomment-3467760785
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added a logic similar to nextcloud's:
When stateVersion is >= 25.11, the module defaults to `uptime-kuma_2`, else `uptime-kuma_1`.

I also added a warning to `pkgs.uptime-kuma` to prompt people to upgrade, but left it pointing to `uptime-kuma_1`, so this is no longer a breaking change.
After 25.11 is released, we can change it to point to `uptime-kuma_2` instead (and remove `uptime-kuma_1` at some point).

It might be difficult to diff the package derivation due to renaming the files, but the only changes were removing `nativeBuildInputs = [ python3 ];` for v2, and changing `rev` to `tag` in `fetchFromGitHub`.
