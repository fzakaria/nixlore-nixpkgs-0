From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: render default settings in option search, disable sign up per default
Date: Sun, 24 May 2026 22:33:00 +0000
Message-ID: <522041.rc3295439548@nixpkgs.nixlore.dev>
In-Reply-To: <522041.rc3272649756@nixpkgs.nixlore.dev>
References: <522041@nixpkgs.nixlore.dev> <522041.rc3272649756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522041#discussion_r3295439548
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -434,7 +458,7 @@ in
>        group = "fossorial";
>        dataDir = "${cfg.dataDir}/config/traefik";
>        staticConfigOptions = {
> -        providers.http = {
> +        providers.http = lib.mkIf finalSettings.flags.enable_integration_api {

hmm, I might have mixed something up
