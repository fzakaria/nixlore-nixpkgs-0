From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {darwin.*,overrideSDK}: convert compatibility stubs to throws
Date: Sat, 16 Aug 2025 02:26:53 +0000
Message-ID: <429387.rc2280144489@nixpkgs.nixlore.dev>
In-Reply-To: <429387.rc2258426469@nixpkgs.nixlore.dev>
References: <429387@nixpkgs.nixlore.dev> <429387.rc2258426469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429387#discussion_r2280144489
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1530,6 +1530,8 @@ mapAliases {
>    oraclejdk11 = throw "All Oracle JDKs and JREs were dropped due to being unmaintained and heavily insecure. OpenJDK provides compatible replacements for JDKs and JREs."; # Added 2024-11-01
>    OSCAR = oscar; # Added 2024-06-12
>    osxfuse = throw "'osxfuse' has been renamed to/replaced by 'macfuse-stubs'"; # Converted to throw 2024-10-17
> +  overrideSDK = "overrideSDK has been removed as it was a legacy compat
> +ibility stub, use `apple-sdk_*` or `darwinMinVersionHook` in build inputs instead; see <https://nixos.org/manual/nixpkgs/stable/#sec-darwin> for documentation"; # Added 2025-08-04

(I also just removed the verbiage and pointed to the existing docs on the matter; most uses of `overrideSDK` will be totally droppable.)
