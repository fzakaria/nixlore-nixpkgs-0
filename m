From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moodle: fix module and package for Moodle 5.1+
Date: Fri, 13 Nov 2026 16:29:27 +0000
Message-ID: <527493.rc4565906494@nixpkgs.nixlore.dev>
In-Reply-To: <527493.rc4530549966@nixpkgs.nixlore.dev>
References: <527493@nixpkgs.nixlore.dev> <527493.rc4530549966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527493#discussion_r4565906494
X-GitHub-Login: SuperSandro2000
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

Someone could do that, but we almost never account such cases for almost any module because then we could assume nothing. Please drop the version condition and only consider the package(s) in nixpkgs for the module.
