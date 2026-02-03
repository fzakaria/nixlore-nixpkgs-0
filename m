From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] py3dtiles: init at 12.0.0
Date: Tue, 03 Feb 2026 08:14:56 +0000
Message-ID: <485301.rc2757799440@nixpkgs.nixlore.dev>
In-Reply-To: <485301.rc2757756059@nixpkgs.nixlore.dev>
References: <485301@nixpkgs.nixlore.dev> <485301.rc2757756059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485301#discussion_r2757799440
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py3dtiles/default.nix b/pkgs/development/python-modules/py3dtiles/default.nix
> @@ -0,0 +1,134 @@
> [...]
> +      py3dtiles convert --out test1 ./tests/fixtures/simple.xyz
> +      py3dtiles convert --out test2 ./tests/fixtures/with_srs_3857.las
> +      py3dtiles convert tests/fixtures/simple.ply
> +      python ${testScript}
> +      runHook postInstallCheck
> +    '';
> +
> +  pythonRelaxDeps = [

Ah I think we just need that: https://gitlab.com/py3dtiles/py3dtiles/-/commit/0f60691434b9ad4afebec29b2eedfcbbe0b8420d, not released yet. 

Maybe it's better to add this patch instead, so that we don't keep `pythonRelayDeps` for ever.
