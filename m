From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rnsd: init
Date: Wed, 10 Jun 2026 15:41:08 +0000
Message-ID: <530406.rc3389615207@nixpkgs.nixlore.dev>
In-Reply-To: <530406.patch.be36232d8a03@nixpkgs.nixlore.dev>
References: <530406@nixpkgs.nixlore.dev> <530406.patch.be36232d8a03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530406#discussion_r3389615207
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/rnsd.nix b/nixos/modules/services/networking/rnsd.nix
> @@ -0,0 +1,81 @@
> [...]
> +      configFile = lib.mkOption {
> +        type = lib.types.path;
> +        description = "Path to rnsd configuration file. This file will be copied to the dataDir on service start.";
> +      };
> +
> +      transportIdentityFile = lib.mkOption {
> +        type = lib.types.path;
> +        description = "Path to rnsd identity file. This file will be copied to the dataDir on service start.";

Might be worth noting that it's not a good idea to put the identity file in the nix store.
