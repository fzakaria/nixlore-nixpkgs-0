From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud: direct pre-signed download link
Date: Wed, 11 Mar 2026 16:11:55 +0000
Message-ID: <498820.rc2919437905@nixpkgs.nixlore.dev>
In-Reply-To: <498820.patch.e536777dd5b1@nixpkgs.nixlore.dev>
References: <498820@nixpkgs.nixlore.dev> <498820.patch.e536777dd5b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498820#discussion_r2919437905
X-GitHub-Login: provokateurin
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

```suggestion
              || cfg.config.objectstore.s3.use_presigned_url == null;
```
Should be like this no? Either the version is 33.0.0 or higher or the option must be empty for everything to be fine.
