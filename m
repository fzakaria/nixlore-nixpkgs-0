From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pointcloud: init at 1.2.5
Date: Thu, 23 Oct 2025 23:25:16 +0000
Message-ID: <454969.rc2457889541@nixpkgs.nixlore.dev>
In-Reply-To: <454969.patch.94ab1ba39c15@nixpkgs.nixlore.dev>
References: <454969@nixpkgs.nixlore.dev> <454969.patch.94ab1ba39c15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454969#discussion_r2457889541
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pointcloud/package.nix b/pkgs/servers/sql/postgresql/ext/pointcloud/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    autoconf
> +    automake
> +    installShellFiles
> +    # for xml2-config
> +    libxml2

`configure: error: could not find libxml2` during cross-compilation.
```suggestion
```
Fix with:
```nix
  configureFlags = [
    (lib.withFeatureAs true "xml2config" (lib.getExe' (lib.getDev libxml2) "xml2-config"))
  ];
```
