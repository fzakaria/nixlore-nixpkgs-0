From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocqide & rocqide-server packages
Date: Mon, 21 Sep 2026 13:10:26 +0000
Message-ID: <544993.rc4062413392@nixpkgs.nixlore.dev>
In-Reply-To: <544993.patch.78d12f54ec83@nixpkgs.nixlore.dev>
References: <544993@nixpkgs.nixlore.dev> <544993.patch.78d12f54ec83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544993#discussion_r4062413392
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocq-modules/rocqide-server/default.nix b/pkgs/development/rocq-modules/rocqide-server/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +  mkRocqDerivation,
> +  rocq-core,
> +  version ? null,
> +}:
> +
> +let
> +  # If the version is not set, use the rocq-core version
> +  version' = if isNull version then rocq-core.version else version;

```suggestion
  version' = if isNull version && rocq-core.version != "dev" then rocq-core.version else version;
```
or
```suggestion
  inherit version;
  defaultVersion = if rocq-core.version != "dev" then rocq-core.version else null;
```
