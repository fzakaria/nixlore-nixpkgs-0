From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix broken-string-escape
Date: Thu, 25 Dec 2025 15:22:41 +0000
Message-ID: <473065.rc2647116569@nixpkgs.nixlore.dev>
In-Reply-To: <473065.rc2646856656@nixpkgs.nixlore.dev>
References: <473065@nixpkgs.nixlore.dev> <473065.rc2646856656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473065#discussion_r2647116569
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/drupal.nix b/nixos/modules/services/web-apps/drupal.nix
> @@ -500,13 +500,13 @@ in
> [...]
> +            "~ /vendor/.*\\.php$" = {
>                extraConfig = ''
>                  deny all;
>                  return 404;
>                '';
>              };
> -            "~* \.(js|css|png|jpg|jpeg|gif|ico|svg)$" = {
> +            "~* \\.(js|css|png|jpg|jpeg|gif|ico|svg)$" = {

Unclear whether or not Drupal even supports apng to begin with-- I don't think it's one of the default file formats the application accepts. Then again, this part of the config is just server plumbing, so making the server accept apng is a matter of modifying this config and mirroring that on the application side, which is trivial.

 I would rather encourage server admins to decide for themselves which file formats their application will take when building their website.
