From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Mon, 22 Sep 2025 14:55:23 +0000
Message-ID: <444470.rc2368847158@nixpkgs.nixlore.dev>
In-Reply-To: <444470.rc2367564187@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev> <444470.rc2367564187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2368847158
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -135,6 +135,7 @@ lib.makeExtensible (
>          version = "2.28.5";
>          hash = "sha256-oIfAHxO+BCtHXJXLHBnsKkGl1Pw+Uuq1PwNxl+lZ+Oc=";
>          self_attribute_name = "nix_2_28";
> +        patches = lib.optional stdenv.hostPlatform.isCygwin ./patches/fix-cygwin-build.patch;

https://github.com/NixOS/nix/pull/14042

This covers the CFLAGS changes.  Note that the remaining patch hunk is no longer necessary in master after:

https://github.com/NixOS/nix/commit/a44dcbff13b7c70aaefd9e99517b30c0546f36d9

I've locally tested that backporting it allows me to build `nixVersions.git`.  I've also ported the CFLAGS changes to the modular build.
