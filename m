From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mlflow{,-server}: fix server startup and missing UI
Date: Fri, 22 May 2026 11:35:29 +0000
Message-ID: <519345.rc3288058084@nixpkgs.nixlore.dev>
In-Reply-To: <519345.patch.cb52e5fc59df@nixpkgs.nixlore.dev>
References: <519345@nixpkgs.nixlore.dev> <519345.patch.cb52e5fc59df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519345#discussion_r3288058084
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlflow/default.nix b/pkgs/development/python-modules/mlflow/default.nix
> @@ -31,26 +28,32 @@
> [...]
>  
> -  src = fetchFromGitHub {
> -    owner = "mlflow";
> -    repo = "mlflow";
> -    tag = "v${finalAttrs.version}";
> -    hash = "sha256-OxhM+KCem0sb9cwtyzrUD/MGfoiiCfgU47qipYRDaFk=";
> +  # We build from the PyPI wheel rather than fetchFromGitHub, because the mlflow-server
> +  # JS UI is absent from GitHub but provided in the wheel.

That's a shame... Hopefully we can build it ourselves too, from source, at some point.
