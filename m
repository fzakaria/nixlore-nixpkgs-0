From: "jcollie" <jcollie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zf: patch to fix Zig 0.15.2 compatibility
Date: Tue, 14 Oct 2025 19:39:45 +0000
Message-ID: <452031.rc2430232316@nixpkgs.nixlore.dev>
In-Reply-To: <452031.rc2430193058@nixpkgs.nixlore.dev>
References: <452031@nixpkgs.nixlore.dev> <452031.rc2430193058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452031#discussion_r2430232316
X-GitHub-Login: jcollie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zf/zf/package.nix b/pkgs/by-name/zf/zf/package.nix
> @@ -6,30 +6,40 @@
> [...]
>    zig = zig_0_15;
> +  zig_hook = zig.hook.overrideAttrs {
> +    zig_default_flags = "-Dcpu=baseline -Doptimize=ReleaseFast --color off";
> +  };
>  in
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "zf";
>    version = "0.10.3";

Fixed.
