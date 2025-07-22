From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.omnom: test snapshot workflow
Date: Tue, 22 Jul 2025 13:16:39 +0000
Message-ID: <426121.rc2222503317@nixpkgs.nixlore.dev>
In-Reply-To: <426121.patch.551b9d240740@nixpkgs.nixlore.dev>
References: <426121@nixpkgs.nixlore.dev> <426121.patch.551b9d240740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426121#discussion_r2222503317
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/omnom/config.nix b/nixos/tests/omnom/config.nix
> @@ -0,0 +1,42 @@
> [...]
> +            dontUnpack = true;
> +            installPhase = ''
> +              runHook preInstall
> +              mkdir -p $out
> +              cp ${pkgs.omnom}/share/addons/omnom_ext_firefox.zip $out/${extid}.xpi
> +              runHook postInstall
> +            '';
> +          }

Seems abit heavy. Maybe `runCommandNoCC` could be used here instead?
