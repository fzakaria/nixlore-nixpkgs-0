From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/paperless: use services.paperless.group option
Date: Tue, 06 Oct 2026 19:37:04 +0000
Message-ID: <570679.rc4199675873@nixpkgs.nixlore.dev>
In-Reply-To: <570679.rc4190283986@nixpkgs.nixlore.dev>
References: <570679@nixpkgs.nixlore.dev> <570679.rc4190283986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570679#discussion_r4199675873
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -66,7 +66,7 @@ let
>      if [[ "$USER" != ${cfg.user} ]]; then
>        ${
>          if config.security.sudo.enable then
> -          "sudo='exec ${config.security.wrapperDir}/sudo -u ${cfg.user} -E'"
> +          "sudo='exec ${config.security.wrapperDir}/sudo -u ${cfg.user} -g ${cfg.group} -E'"

I know that multiple invocations of `-g` are not supported, but I'm not sure if a single flag is. I've removed it again for now, it can be added back if needed.
