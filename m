From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv.mkDerivation: follow-up performance improvements
Date: Sat, 09 May 2026 22:33:26 +0000
Message-ID: <513858.rc3213986255@nixpkgs.nixlore.dev>
In-Reply-To: <513858.rc3213734640@nixpkgs.nixlore.dev>
References: <513858@nixpkgs.nixlore.dev> <513858.rc3213734640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513858#discussion_r3213986255
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -784,10 +784,14 @@ let
> [...]
> +                    raw =
> +                      if attrs ? outputChecks.${name} then
> +                        zipAttrsWith (_: concatLists) [
> +                          attrsOutputChecksFiltered
> +                          (makeOutputChecks attrs.outputChecks.${name})
> +                        ]
> +                      else
> +                        attrsOutputChecksFiltered;

(I’m guessing that explicit output checks are rare enough that we could probably skip the `zipAttrsWith` avoidance for those cases at no meaningful penalty, but I’m not certain.)
