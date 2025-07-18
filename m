From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.omnom: test snapshot workflow
Date: Fri, 18 Jul 2025 04:37:53 +0000
Message-ID: <426121.rc2214875990@nixpkgs.nixlore.dev>
In-Reply-To: <426121.rc2213689316@nixpkgs.nixlore.dev>
References: <426121@nixpkgs.nixlore.dev> <426121.rc2213689316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426121#discussion_r2214875990
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/omnom.nix b/nixos/tests/omnom.nix
> @@ -26,17 +32,117 @@ in
> [...]
> +                  installPhase = ''
> +                    runHook preInstall
> +                    mkdir -p $out
> +                    cp ${pkgs.omnom}/share/addons/omnom_ext_firefox.zip $out/${extid}.xpi
> +                    runHook postInstall
> +                  '';
> +                }
> +              )

It's not strictly related to `omnom`, but a requirement of Firefox, so probably no.  We can add new helper similar to fetchFirefoxAddon.
