From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud: direct pre-signed download link
Date: Fri, 21 Aug 2026 16:51:10 +0000
Message-ID: <498820.rc3832079064@nixpkgs.nixlore.dev>
In-Reply-To: <498820.patch.e536777dd5b1@nixpkgs.nixlore.dev>
References: <498820@nixpkgs.nixlore.dev> <498820.patch.e536777dd5b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498820#discussion_r3832079064
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -214,6 +214,7 @@ let
>                'use_ssl' => ${lib.boolToString s3.useSsl},
>                ${lib.optionalString (s3.region != null) "'region' => '${s3.region}',"}
>                'use_path_style' => ${lib.boolToString s3.usePathStyle},
> +              'use_presigned_url' => ${lib.boolToString s3.usePresignedUrl},

revisiting this, what was the reason we're not setting this `settings`?
