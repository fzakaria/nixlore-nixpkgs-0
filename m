From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: use nixpkgs Chromium for browser previews
Date: Fri, 11 Dec 2026 01:07:16 +0000
Message-ID: <582335.rc4881676612@nixpkgs.nixlore.dev>
In-Reply-To: <582335.rc4725122955@nixpkgs.nixlore.dev>
References: <582335@nixpkgs.nixlore.dev> <582335.rc4725122955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582335#discussion_r4881676612
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code/unwrapped.nix b/pkgs/by-name/t3/t3code/unwrapped.nix
> @@ -229,6 +253,13 @@ stdenv.mkDerivation (
> [...]
> +    }
> +    // lib.optionalAttrs withBrowser {
> +      inherit browser;
> +      tests.browser = callPackage ./browser-test.nix {
> +        inherit browser;
> +        t3code = finalAttrs.finalPackage;
> +      };
>      };

Done in 10a220c9d86e.
