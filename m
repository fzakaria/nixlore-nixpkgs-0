From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fluffychat: 2.9.4 -> 2.11.1
Date: Wed, 21 Oct 2026 14:34:43 +0000
Message-ID: <575985.rc4338137885@nixpkgs.nixlore.dev>
In-Reply-To: <575985.patch.a8926e7db5e5@nixpkgs.nixlore.dev>
References: <575985@nixpkgs.nixlore.dev> <575985.patch.a8926e7db5e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575985#discussion_r4338137885
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dart/package-source-builders/flutter-secure-storage-linux/default.nix b/pkgs/development/compilers/dart/package-source-builders/flutter-secure-storage-linux/default.nix
> @@ -14,6 +16,18 @@ stdenv.mkDerivation {
> [...]
> +    #       but they're currently required because the derivation that actually
> +    #       needs the libsecret headers & cflags is the final flutter app, NOT
> +    #       this pub package (because flutter compiles everything at the end instead
> +    #       of having intermediate objects like the more traditional workflow
> +    #       stdenv is built for). this means that, since libsecret's headers
> +    #       depend on libgcrypt & libgpg-error, they _also_ need to be present
> +    #       in the final derivation's inputs (and, if they had build inputs
> +    #       themselves, we'd also need to add these here, etc. ad infinitum)

thank you this is very helpful
