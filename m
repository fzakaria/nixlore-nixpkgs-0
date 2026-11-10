From: "timoschwarzer" <timoschwarzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moodle: fix module and package for Moodle 5.1+
Date: Tue, 10 Nov 2026 21:23:34 +0000
Message-ID: <527493.rc4530708726@nixpkgs.nixlore.dev>
In-Reply-To: <527493.rc4530549966@nixpkgs.nixlore.dev>
References: <527493@nixpkgs.nixlore.dev> <527493.rc4530549966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527493#discussion_r4530708726
X-GitHub-Login: timoschwarzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/moodle.nix b/nixos/modules/services/web-apps/moodle.nix
> @@ -325,20 +325,29 @@ in
> [...]
> -              Options -Indexes
> -              DirectoryIndex index.php
> -            </Directory>
> -          '';
> -        }
> +        (
> +          let
> +            documentRoot =

Can't you override `package` to use an older version of Moodle, in case you can't upgrade Moodle but want to update NixOS?
