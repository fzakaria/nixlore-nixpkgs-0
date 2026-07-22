From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.ron: init
Date: Wed, 22 Jul 2026 02:42:47 +0000
Message-ID: <440544.rc3627039498@nixpkgs.nixlore.dev>
In-Reply-To: <440544.patch.350399c39052@nixpkgs.nixlore.dev>
References: <440544@nixpkgs.nixlore.dev> <440544.patch.350399c39052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440544#discussion_r3627039498
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/ron.nix b/lib/ron.nix
> @@ -0,0 +1,741 @@
> [...]
> +                        index: element:
> +                        "${nextIndent}${toRON' nextOptions element}${lib.optionalString (index != count) ","}"
> +                      ) value.values
> +                    },\n${indent})"
> +                else
> +                  value.variant
> +              else if value._type == "ron-map" then
> +                assert lib.assertMsg (value ? attrs) "map type must have a value.";

If we are going to do this at eval-time (which I don't think we should), we should really stop using assertMsg. See https://github.com/NixOS/nixpkgs/issues/523851.
