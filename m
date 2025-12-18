From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] apache-airflow: 2.10.5 -> 3.1.6
Date: Thu, 18 Dec 2025 11:33:10 +0000
Message-ID: <434461.rc2630687401@nixpkgs.nixlore.dev>
In-Reply-To: <434461.r3592264203@nixpkgs.nixlore.dev>
References: <434461@nixpkgs.nixlore.dev> <434461.r3592264203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434461#discussion_r2630687401
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apache-airflow3/python-package.nix b/pkgs/by-name/ap/apache-airflow3/python-package.nix
> @@ -0,0 +1,470 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Platform to programmatically author, schedule and monitor workflows";
> +    homepage = "https://airflow.apache.org/";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ taranarmo ];
> +    mainProgram = "airflow";
> +  };

Another with lib:


```suggestion
  meta = {
    description = "Platform to programmatically author, schedule and monitor workflows";
    homepage = "https://airflow.apache.org/";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ taranarmo ];
    mainProgram = "airflow";
  };
```
