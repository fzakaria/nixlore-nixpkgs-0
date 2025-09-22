From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Mon, 22 Sep 2025 16:29:39 +0000
Message-ID: <444470.rc2369301634@nixpkgs.nixlore.dev>
In-Reply-To: <444470.rc2367564187@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev> <444470.rc2367564187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2369301634
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -135,6 +135,7 @@ lib.makeExtensible (
>          version = "2.28.5";
>          hash = "sha256-oIfAHxO+BCtHXJXLHBnsKkGl1Pw+Uuq1PwNxl+lZ+Oc=";
>          self_attribute_name = "nix_2_28";
> +        patches = lib.optional stdenv.hostPlatform.isCygwin ./patches/fix-cygwin-build.patch;

https://github.com/NixOS/nix/pull/13929 I'll backport the removing of dead code to help with this.
