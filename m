From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nushellPlugins.*: automatically patch dependencies to support current nushell version
Date: Mon, 08 Sep 2025 12:08:59 +0000
Message-ID: <441173.rc2330047903@nixpkgs.nixlore.dev>
In-Reply-To: <441173.patch.16e2b5296cca@nixpkgs.nixlore.dev>
References: <441173@nixpkgs.nixlore.dev> <441173.patch.16e2b5296cca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441173#discussion_r2330047903
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/plugins/default.nix b/pkgs/shells/nushell/plugins/default.nix
> @@ -22,25 +24,154 @@ lib.makeScope newScope (
> [...]
>          #   versions of nushell). If this fails, either update the plugin or mark
>          #   as broken.
> -        withChecks = p.overrideAttrs (
> -          final: _prev: {
> -            doInstallCheck = true;
> -            nativeInstallCheckInputs = [ versionCheckHook ];
> +        withChecks =
> +          p:

Why must this be function composition, if the previous pattern of chaining `overrideAttrs` worked fine? It seems unrelated to this PR
