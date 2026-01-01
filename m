From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add rule for `pam_umask`
Date: Thu, 01 Jan 2026 19:31:45 +0000
Message-ID: <464322.rc2656567565@nixpkgs.nixlore.dev>
In-Reply-To: <464322.patch.9f7a1598dfc8@nixpkgs.nixlore.dev>
References: <464322@nixpkgs.nixlore.dev> <464322.patch.9f7a1598dfc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464322#discussion_r2656567565
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -2208,6 +2221,8 @@ in
>        };
>      };
>  
> +    security.pam.enableUMask = lib.mkEnableOption "umask PAM module";

Is there a use case for enabling `pam_umask` for _every_ PAM service? It might be better to skip this `security.pam.enableUMask` option and recommend/document that users set `security.pam.services.login.enableUMask` instead. (Or we could deprecate it whenever we fix the default.)
