From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] apache-airflow: 2.10.5 -> 3.1.6
Date: Thu, 08 Jan 2026 13:43:47 +0000
Message-ID: <434461.rc2672415948@nixpkgs.nixlore.dev>
In-Reply-To: <434461.patch.0b2284a690d6@nixpkgs.nixlore.dev>
References: <434461@nixpkgs.nixlore.dev> <434461.patch.0b2284a690d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434461#discussion_r2672415948
X-GitHub-Login: wolfgangwalther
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

Note: I am inheriting the airflow version for the task SDK here, which is technically wrong - the current SDK version is 1.1.5, not 3.1.5. If we wanted to put the correct version here, we'd need the update script to update it accordingly as well.
