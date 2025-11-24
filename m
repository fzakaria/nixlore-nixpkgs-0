From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ollama: add `syncModels` to remove models not defined in `loadModels`
Date: Mon, 24 Nov 2025 01:27:00 +0000
Message-ID: <463358.rc2554475597@nixpkgs.nixlore.dev>
In-Reply-To: <463358.rc2554208396@nixpkgs.nixlore.dev>
References: <463358@nixpkgs.nixlore.dev> <463358.rc2554208396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463358#discussion_r2554475597
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
> @@ -11,6 +11,7 @@ let
>    ollamaPackage = cfg.package.override { inherit (cfg) acceleration; };
>  
>    staticUser = cfg.user != null && cfg.group != null;
> +  loadModels = builtins.filter (model: model != "") cfg.loadModels;

Use `apply = builtins.filter (model: model != "")` in mkOption
