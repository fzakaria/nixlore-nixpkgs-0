From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] civicrm init at 6.15.3
Date: Wed, 01 Jul 2026 18:16:09 +0000
Message-ID: <537513.rc3508172868@nixpkgs.nixlore.dev>
In-Reply-To: <537513.patch.c6a64e8e4562@nixpkgs.nixlore.dev>
References: <537513@nixpkgs.nixlore.dev> <537513.patch.c6a64e8e4562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537513#discussion_r3508172868
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cv/cv/package.nix b/pkgs/by-name/cv/cv/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    meta = {
> +      homepage = "https://civicrm.org/";
> +      changelog = "https://github.com/civicrm/cv/releases/tag/v${oldAttrs.version}";
> +      description = "CiviCRM CLI Utility";
> +      license = lib.licenses.agpl3Plus;
> +      maintainers = [ lib.maintainers.b12f ];
> +    };
> +  })

this whole thing better be replaced by a [`wrapProgram`](https://nixos.org/manual/nixpkgs/unstable/#fun-wrapProgram) call in `postInstall`, if you need it in that specific way

otherwise refer to the PHP section of the Nixpkgs manual
