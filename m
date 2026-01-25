From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harper: 1.4.1 -> 1.5.1
Date: Sun, 25 Jan 2026 18:47:35 +0000
Message-ID: <482827.c3797079112@nixpkgs.nixlore.dev>
In-Reply-To: <482827@nixpkgs.nixlore.dev>
References: <482827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482827#issuecomment-3797079112
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the .vsix file is essentially a zip file. The fetchurl args are set in `pkgs/applications/editors/vscode/extensions/mktplcExtRefToFetchArgs.nix`.

Because we don't unpack the zip and compute a recursive hash we are at the mercy of the CDN on whether their compression is reproducible. This problem is larger than just the harper vscode extension. 

For now merging this is IMO fine. The larger fix would be to perhaps add a `unpack=true` argument to `fetchVsixFromVscodeMarketplace` which makes it use `fetchzip` instead of `fetchurl`, and adapt `unpack-vsix-setup-hook.sh` to be able to work with that.
