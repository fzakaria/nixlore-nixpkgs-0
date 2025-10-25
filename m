From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-binstall: 1.15.7 -> 1.15.9, fix CVE-2025-62518, add versionCheckHook
Date: Sat, 25 Oct 2025 10:14:44 +0000
Message-ID: <455310.rc2462705309@nixpkgs.nixlore.dev>
In-Reply-To: <455310.rc2461681031@nixpkgs.nixlore.dev>
References: <455310@nixpkgs.nixlore.dev> <455310.rc2461681031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455310#discussion_r2462705309
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-binstall/package.nix b/pkgs/by-name/ca/cargo-binstall/package.nix
> @@ -1,25 +1,35 @@
> [...]
> +    hash = "sha256-Veus7CAjnmBwHFL9/AS0EJe362HhenKBaETwwLNLn68=";
>    };
>  
> -  cargoHash = "sha256-a9X8L4AZWhlcQ5lVo0I1GL2wpCjOClNuZLy+GwHJDcA=";
> +  cargoPatches = [
> +    (fetchpatch2 {
> +      name = "CVE-2025-62518-fix";
> +      url = "https://github.com/cargo-bins/cargo-binstall/commit/f79baa6f399256d19c79efb8e885ae5b3e2e6482.patch?full_index=1";

PR has been merged but commit hash changed to 8473f015e2de147eb13739b1e96421a223a97038 so that needs to be updated (although hopefully they'll still make a release this week so we can drop the patch entirely)
