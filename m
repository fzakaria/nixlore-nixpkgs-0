From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] {folly,fizz,mvfst,wangle,fbthrift,fb303,edencommon,watchman}: 2025.09.15.00 -> 2025.10.13.00
Date: Wed, 15 Oct 2025 19:25:08 +0000
Message-ID: <452049.rc2433703213@nixpkgs.nixlore.dev>
In-Reply-To: <452049.rc2430533043@nixpkgs.nixlore.dev>
References: <452049@nixpkgs.nixlore.dev> <452049.rc2430533043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452049#discussion_r2433703213
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edencommon/package.nix b/pkgs/by-name/ed/edencommon/package.nix
> @@ -76,9 +76,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +            "ProcessInfoCache.addFromMultipleThreads"
> +          ]
> +          ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +            # https://git.lix.systems/lix-project/lix/issues/913 and CppNix
> +            # equivalent; remove after those are fixed.
> +            "UnixSocket.sendDataAndFiles"
> +          ]
> +        ))

yup, that works. okay. good enough for me. reverted that chunk.
