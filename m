From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pulseaudio: add tcp.{port,openFirewall} options
Date: Fri, 05 Dec 2025 10:11:38 +0000
Message-ID: <466504.rc2592128752@nixpkgs.nixlore.dev>
In-Reply-To: <466504.rc2592120310@nixpkgs.nixlore.dev>
References: <466504@nixpkgs.nixlore.dev> <466504.rc2592120310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466504#discussion_r2592128752
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/pulseaudio.nix b/nixos/modules/services/audio/pulseaudio.nix
> @@ -226,6 +240,12 @@ in
>    config = lib.mkIf cfg.enable (
>      lib.mkMerge [
>        {
> +        assertions = [
> +          {
> +            assertion = cfg.tcp.openFirewall && isNull cfg.tcp.port;

> `assertion` should be the condition where things work correctly

Thanks again! I copied that assertion from `ldso.nix`...
