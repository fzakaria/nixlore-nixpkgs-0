From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/tests: support a few more running on darwin + hygiene
Date: Tue, 08 Sep 2026 10:35:09 +0000
Message-ID: <551799.rc3956962423@nixpkgs.nixlore.dev>
In-Reply-To: <551799.patch.47453ae54473@nixpkgs.nixlore.dev>
References: <551799@nixpkgs.nixlore.dev> <551799.patch.47453ae54473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551799#discussion_r3956962423
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gitea.nix b/nixos/tests/gitea.nix
> @@ -28,10 +28,18 @@ let
> [...]
> +        module
> +      ];
> +      name = "${gitea.pname}-${type}";
> +      nodes.server.services.gitea.settings.database = { inherit type; };
> +    };
> +  module =
> +    { config, ... }:
> +    {

All I needed was `{ config, ... }:` but the formatter would reindent if I left it at that.
This way it keeps the indentation of the code the same.

The `nameValuePair` call is replaced by `genAttrs` below.
