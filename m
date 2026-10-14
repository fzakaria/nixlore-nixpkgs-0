From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.updater: write json files instead of editing nix
Date: Wed, 14 Oct 2026 23:18:03 +0000
Message-ID: <573007.rc4277298920@nixpkgs.nixlore.dev>
In-Reply-To: <573007.rc4276396369@nixpkgs.nixlore.dev>
References: <573007@nixpkgs.nixlore.dev> <573007.rc4276396369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573007#discussion_r4277298920
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clion/package.nix b/pkgs/by-name/cl/clion/package.nix
> @@ -18,37 +18,26 @@
> [...]
> -    aarch64-darwin = {
> -      url = "https://download.jetbrains.com/cpp/CLion-2026.2.0.1-aarch64.dmg";
> -      hash = "sha256-nkkJ80rc1bApEBMZT0ZjZQcnhkzAG3i1p9GhQUA4gT4=";
> -    };
> -  };
> -  # update-script-end: urls
> +  inherit (stdenv.hostPlatform) system;
> +  inherit (lib.importJSON ./version.json)

Yeah, I agree it's not ideal. I did it this way because it was simple to keep consistent across all packages, keeps the diff minimal, and avoids package rebuilds.

A similar solution could bind `versionInfo = importJSON ./version.json` and inherit from that in the drv-attrs. I just wasn't sure `versionInfo` was the best name and didn't want to start bike shedding names.

Another approach could teach `mkJetBrainsPackage` about `urls`, so that it becomes responsible for creating `src`. Feels like that violates separation of concerns, but it would be DRYer.
