From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wallos: init at 4.9.5
Date: Wed, 17 Jun 2026 22:20:38 +0000
Message-ID: <531454.rc3431807864@nixpkgs.nixlore.dev>
In-Reply-To: <531454.patch.15e268f250d1@nixpkgs.nixlore.dev>
References: <531454@nixpkgs.nixlore.dev> <531454.patch.15e268f250d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531454#discussion_r3431807864
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wallos.nix b/nixos/modules/services/web-apps/wallos.nix
> @@ -0,0 +1,1015 @@
> [...]
> +      smtp_password = ${
> +        if cfg.admin.smtp.password == null then "None" else builtins.toJSON cfg.admin.smtp.password
> +      }
> +      smtp_password_file = ${
> +        if cfg.admin.smtp.passwordFile == null then
> +          "None"
> +        else
> +          builtins.toJSON (toString cfg.admin.smtp.passwordFile)

Why is toJSON necessary here?
