From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Revert "python3Packages.dataset: use sqlalchemy_1_4"
Date: Wed, 07 Jan 2026 20:23:34 +0000
Message-ID: <477562.rc2669964513@nixpkgs.nixlore.dev>
In-Reply-To: <477562.patch.1c5f9b969d6e@nixpkgs.nixlore.dev>
References: <477562@nixpkgs.nixlore.dev> <477562.patch.1c5f9b969d6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477562#discussion_r2669964513
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dataset/default.nix b/pkgs/development/python-modules/dataset/default.nix
> @@ -45,5 +43,8 @@ buildPythonPackage rec {
>      homepage = "https://dataset.readthedocs.io";
>      license = lib.licenses.mit;
>      maintainers = with lib.maintainers; [ xfnw ];
> +    # SQLAlchemy >= 2.0.0 is unsupported
> +    # https://github.com/pudo/dataset/issues/411
> +    broken = lib.versionAtLeast sqlalchemy.version "2.0.0";

Yeah, I guess that's fair. That is a disheartening thread.
