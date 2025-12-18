From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] apache-airflow: 2.10.5 -> 3.1.6
Date: Thu, 18 Dec 2025 11:22:33 +0000
Message-ID: <434461.rc2630653896@nixpkgs.nixlore.dev>
In-Reply-To: <434461.r3592264203@nixpkgs.nixlore.dev>
References: <434461@nixpkgs.nixlore.dev> <434461.r3592264203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434461#discussion_r2630653896
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apache-airflow3/package.nix b/pkgs/by-name/ap/apache-airflow3/package.nix
> @@ -0,0 +1,246 @@
> [...]
> +    self = python;
> +    packageOverrides = pySelf: pySuper: {
> +      connexion = pySuper.connexion.overridePythonAttrs (o: rec {
> +        version = "2.14.2";
> +        src = fetchFromGitHub {
> +          owner = "spec-first";
> +          repo = "connexion";
> +          rev = "refs/tags/${version}";

You're already using `tag` mostly consistently elsewhere, so let's do here as well:


```suggestion
          tag = version;
```

There are a lot more in the same file further down.
