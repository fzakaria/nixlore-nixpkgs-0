From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] windows.sdk: init at 17.14.9+36310.24.-july.2025-
Date: Wed, 30 Jul 2025 20:11:53 +0000
Message-ID: <429005.rc2243753502@nixpkgs.nixlore.dev>
In-Reply-To: <429005.rc2243543303@nixpkgs.nixlore.dev>
References: <429005@nixpkgs.nixlore.dev> <429005.rc2243543303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429005#discussion_r2243753502
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/windows/msvcSdk/default.nix b/pkgs/os-specific/windows/msvcSdk/default.nix
> @@ -0,0 +1,132 @@
> [...]
> +    xwinArgs = [
> +      "--accept-license"
> +      "--cache-dir=xwin-out"
> +      "--manifest=${./manifest.json}"
> +      "--arch=${arch}"
> +      "splat"
> +      "--preserve-ms-arch-notation"
> +      "--use-winsysroot-style"

`"--use-winsysroot-style"`? Yeah it combines them to how Microsoft does it on windows. Without that flag it just requires how it was in a previous commit, you can see the diff here on lines 104 and 105
https://github.com/NixOS/nixpkgs/compare/2086f8daee6bfc3c693548b12f577ca09cb18283..bee4f2aa104f2af639b88333c0d89cc63fb83e36#diff-a6b20d16ecce6e45aa55f20a50a53706a55bfdf20ec12ffd1842c929e3e60003L103-L106
