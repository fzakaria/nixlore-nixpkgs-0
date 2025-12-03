From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hayabusa-sec: 3.3.0-unstable-2025-07-17 -> 3.7.0-unstable-2025-12-02
Date: Wed, 03 Dec 2025 01:32:30 +0000
Message-ID: <466855.rc2583334583@nixpkgs.nixlore.dev>
In-Reply-To: <466855.rc2580453709@nixpkgs.nixlore.dev>
References: <466855@nixpkgs.nixlore.dev> <466855.rc2580453709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466855#discussion_r2583334583
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hayabusa-sec/package.nix b/pkgs/by-name/ha/hayabusa-sec/package.nix
> @@ -2,27 +2,30 @@
> [...]
>    openssl,
>    rust-jemalloc-sys,
>  }:
>  
>  rustPlatform.buildRustPackage {
>    pname = "hayabusa-sec";
> -  version = "3.3.0-unstable-2025-07-17";
> +  version = "3.7.0-unstable-2025-11-22";

Ok thanks. Just to clarify that here I prefer the latest commit approach mostly because of frequent SIGMA rules update. The usage of the `unstableGitUpdater` allows to automate the update of the package and less effort from me for this kind of package, otherwise, if I go for stable version, if SIGMA rules are updated (the git submodule), I should wait and hope that a stable version comes out soon. Also, frequently I need to manually check upstream if a new stable version comes out.

Also here, my PR is not mainly intended to update Hayabusa. The current package in the repo does not work because of missing sigma rules. I opened this PR to fix that issue. In case, I would move the stable/unstable discussion for the future, but I would need of the fix on this PR to at least make hayabusa working.
