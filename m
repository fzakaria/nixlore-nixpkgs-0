From: "prescientmoon" <prescientmoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Fri, 21 Aug 2026 13:31:37 +0000
Message-ID: <547171.rc3830576028@nixpkgs.nixlore.dev>
In-Reply-To: <547171.rc3821102287@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.rc3821102287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r3830576028
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/secrets/default.nix b/nixos/modules/security/secrets/default.nix
> @@ -0,0 +1,349 @@
> [...]
> +    }
> +  );
> +
> +  promptModule = submodule (
> +    { name, ... }:
> +    {
> +      options = {
> +        name = lib.mkOption {

This is intended, as `promptName` are currently only used internally by the CLI, and never get communicated to the backend. Since I mentioned I'm going to change this (under another one of your suggestions), I think making `promptName` a `safeName` is a good idea.
