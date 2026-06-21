From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] riotx: init at 1.15.0; riot-redis: drop
Date: Sun, 21 Jun 2026 14:23:35 +0000
Message-ID: <529257.rc3448562909@nixpkgs.nixlore.dev>
In-Reply-To: <529257.patch.ecd1fc16d56b@nixpkgs.nixlore.dev>
References: <529257@nixpkgs.nixlore.dev> <529257.patch.ecd1fc16d56b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529257#discussion_r3448562909
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/riotx/package.nix b/pkgs/by-name/ri/riotx/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  buildInputs = [ jre_headless ];
> +
> +  postPatch = ''
> +    substituteInPlace bin/riotx \
> +      --replace-fail 'JAVA_HOME=$APP_HOME' 'JAVA_HOME=${jre_headless}'
> +  '';
> +
> +  installPhase = ''

could add `versionCheckHook` since program includes `--version` switch:

```
$ results/riotx-aarch64-darwin/bin/riotx --version
------------------------------------------------------------
riotx 1.11.2
------------------------------------------------------------
Build time:   2026-05-26 22:10:21
Revision:     11d310b
JVM:          21.0.11 (Azul Systems, Inc. 21.0.11+10-LTS)
------------------------------------------------------------
```
