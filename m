From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.camlp5:_8.03.2_=E2=86=92_8.04.00?=
Date: Thu, 23 Oct 2025 12:43:15 +0000
Message-ID: <454641.rc2455001908@nixpkgs.nixlore.dev>
In-Reply-To: <454641.patch.e9fc04cf0f23@nixpkgs.nixlore.dev>
References: <454641@nixpkgs.nixlore.dev> <454641.patch.e9fc04cf0f23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454641#discussion_r2455001908
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -2245,7 +2245,21 @@ let
> [...]
> +                })
> +              else
> +                camlp5;
> +          in
> +          {
> +            camlp5 = camlp5_;
> +          }
> +        );

cosmetic, feel free to dismiss


```suggestion
        hol_light = callPackage ../applications/science/logic/hol_light {
          camlp5 =
            if lib.versionAtLeast camlp5.version "8.04.00" then
              camlp5.overrideAttrs {
                version = "8.03.2";
                __intentionallyOverridingVersion = true;
              }
            else
              camlp5;
        };
```
