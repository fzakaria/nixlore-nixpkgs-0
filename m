From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kakaotalk: init at 25.7.3
Date: Sat, 23 Aug 2025 22:57:53 +0000
Message-ID: <436278.rc2296359487@nixpkgs.nixlore.dev>
In-Reply-To: <436278.patch.974b48876a5b@nixpkgs.nixlore.dev>
References: <436278@nixpkgs.nixlore.dev> <436278.patch.974b48876a5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436278#discussion_r2296359487
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kakaotalk/package.nix b/pkgs/by-name/ka/kakaotalk/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +  makeWrapper,
> +  copyDesktopItems,
> +  makeDesktopItem,
> +  runtimeShell,
> +  wine,
> +}:
> +
> +stdenv.mkDerivation rec {

Lets use `finalAttrs` which is a nixpkgs pattern that avoid `rec` pitfalls:
- #315337
