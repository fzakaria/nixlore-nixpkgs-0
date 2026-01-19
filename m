From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] apache-airflow: 2.10.5 -> 3.1.6
Date: Mon, 19 Jan 2026 09:10:12 +0000
Message-ID: <434461.rc2703873592@nixpkgs.nixlore.dev>
In-Reply-To: <434461.rc2672415948@nixpkgs.nixlore.dev>
References: <434461@nixpkgs.nixlore.dev> <434461.rc2672415948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434461#discussion_r2703873592
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apache-airflow/python-package.nix b/pkgs/by-name/ap/apache-airflow/python-package.nix
> @@ -2,332 +2,386 @@
> [...]
> +      # https://github.com/apache/airflow/commit/c474be9ff06cf16bf96f93de9a09e30ffc476bee
> +      "fastapi"
> +    ];
> +  };
> +
> +  taskSdk = buildPythonPackage {
> +    pname = "task-sdk";
> +    inherit src version;

I believe since it's internal version of the sdk and it's binded to specific version of AF, it's not strictly correct to inherit AF version though tolerable at least for now
