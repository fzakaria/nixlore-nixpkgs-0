From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] php86: init at 8.6.0RC3
Date: Fri, 09 Oct 2026 14:24:00 +0000
Message-ID: <570303.rc4231151625@nixpkgs.nixlore.dev>
In-Reply-To: <570303.patch.2cee5df753da@nixpkgs.nixlore.dev>
References: <570303@nixpkgs.nixlore.dev> <570303.patch.2cee5df753da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570303#discussion_r4231151625
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/ast/default.nix b/pkgs/development/php-packages/ast/default.nix
> @@ -18,6 +19,19 @@ buildPecl {
>      sha256 = "sha256-TGMZA3Qe+/TwG+FIevrcQzy/ufCyN8sXKjsPrnz3K1Q=";
>    };
>  
> +  patches = [
> +    # Support PHP 8.6, backported from upstream master
> +    (fetchpatch {
> +      name = "php86-support.patch";
> +      url = "https://github.com/nikic/php-ast/commit/64ea7276bc.patch";

Please use long commit hash. Otherwise, it can get invalidated easily.
