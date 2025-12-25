From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix broken-string-escape
Date: Thu, 25 Dec 2025 11:07:03 +0000
Message-ID: <473065.rc2646871250@nixpkgs.nixlore.dev>
In-Reply-To: <473065.rc2646856656@nixpkgs.nixlore.dev>
References: <473065@nixpkgs.nixlore.dev> <473065.rc2646856656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473065#discussion_r2646871250
X-GitHub-Login: piegamesde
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

That's a bit the question, do we want to do a purely syntactic bug-preserving transformation or do we want to fix the issues where we see them? I'm leaning towards fixing at least the obvious cases even though that is a semantic change.
