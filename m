From: "rachitvrma" <rachitvrma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/noctalia-greeter: add setting
Date: Sat, 19 Sep 2026 02:14:47 +0000
Message-ID: <563995.rc4051922172@nixpkgs.nixlore.dev>
In-Reply-To: <563995.rc4031085161@nixpkgs.nixlore.dev>
References: <563995@nixpkgs.nixlore.dev> <563995.rc4031085161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563995#discussion_r4051922172
X-GitHub-Login: rachitvrma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/noctalia-greeter.nix b/nixos/modules/services/display-managers/noctalia-greeter.nix
> @@ -85,43 +99,64 @@ in
> [...]
> -    mkIf cfg.enable {
> -      assertions = [
> -        {
> -          assertion = (config.users.users.${user} or { }) != { };
> -          message = "noctalia-greeter: user ${user} does not exist. Please create it before referencing it.";
> -        }
> -      ];
> +    mkMerge [

Sorry for the late reply - missed that this needed a follow-up. To answer your question: you're right, `mkMerge` wasn't needed here. Nesting the `mkIf` inside the existing `mkIf cfg.enable` works fine and keeps the diff minimal. Thanks for the review! Just in my learning phase with Nix, ig.
