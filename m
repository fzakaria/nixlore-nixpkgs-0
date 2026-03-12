From: "ser" <ser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud: direct pre-signed download link
Date: Thu, 12 Mar 2026 11:47:45 +0000
Message-ID: <498820.rc2924072805@nixpkgs.nixlore.dev>
In-Reply-To: <498820.rc2919437905@nixpkgs.nixlore.dev>
References: <498820@nixpkgs.nixlore.dev> <498820.rc2919437905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498820#discussion_r2924072805
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -1314,6 +1324,14 @@ in
>                Use `services.nextcloud.secrets.mail_smtppassword` instead and set it to a file containing the password.
>              '';
>            }
> +          {
> +            assertion =
> +              lib.versionAtLeast cfg.package.version "33.0.0"
> +              || cfg.config.objectstore.s3.use_presigned_url != null;

I really do not know why I included the second line in assertion, I have removed it completely now and left the essential part.
