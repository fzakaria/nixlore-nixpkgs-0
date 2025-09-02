From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gg-jj: patch lockfile to fix mismatched NPM/Cargo versions of Tauri
Date: Tue, 02 Sep 2025 08:11:05 +0000
Message-ID: <439100.rc2315276811@nixpkgs.nixlore.dev>
In-Reply-To: <439100.patch.6de5f37cdbbe@nixpkgs.nixlore.dev>
References: <439100@nixpkgs.nixlore.dev> <439100.patch.6de5f37cdbbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439100#discussion_r2315276811
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gg/gg-jj/package.nix b/pkgs/by-name/gg/gg-jj/package.nix
> @@ -33,10 +34,23 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>    };
>  
> +  patches = [
> +    # Remove after https://github.com/gulbanana/gg/pull/68 is released
> +    (fetchpatch {
> +      url = "https://github.com/gulbanana/gg/commit/627de4bd148229a1feb327262b9f0b2a75077ed3.patch";
> +      hash = "sha256-V7mGU8a4o1WVRpBzdAEvXhkvMGLmgrMi77fou0nvYFg=";
> +    })

Since it's not upstream yet, the patch should be remain vendored per pkgs/README.md.
