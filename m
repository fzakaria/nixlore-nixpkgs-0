From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix broken-string-escape
Date: Thu, 25 Dec 2025 13:19:32 +0000
Message-ID: <473065.rc2647023174@nixpkgs.nixlore.dev>
In-Reply-To: <473065.rc2639124137@nixpkgs.nixlore.dev>
References: <473065@nixpkgs.nixlore.dev> <473065.rc2639124137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473065#discussion_r2647023174
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/drupal.nix b/nixos/modules/services/web-apps/drupal.nix
> @@ -518,7 +518,7 @@ in
>                  try_files $uri @rewrite;
>                '';
>              };
> -            "~ ^(/[a-z\-]+)?/system/files/" = {
> +            "~ ^(/[a-z\\-]+)?/system/files/" = {

Oof. I'll give it a shot. All the proposed changes in this file are related to nginx server configs for a PHP website builder. It looks like a lot of the changes are new escape sequences for the file matching rules.

I suspect these proposed changes would break the way the server works because they're already escaped RegEx patterns.

The nginx rules defined here are the reccomended defaults from upstream, so changing them isn't really an option.
