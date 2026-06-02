From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cgit: serve assets below `...nginx.location`
Date: Tue, 02 Jun 2026 15:11:36 +0000
Message-ID: <526873.rc3342296654@nixpkgs.nixlore.dev>
In-Reply-To: <526873.rc3338092483@nixpkgs.nixlore.dev>
References: <526873@nixpkgs.nixlore.dev> <526873.rc3338092483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526873#discussion_r3342296654
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cgit.nix b/nixos/modules/services/networking/cgit.nix
> @@ -300,12 +309,27 @@ in
> [...]
> +              )
> +              (
> +                lib.filterAttrs (option: fileName: !cfg.settings ? ${option}) {
> +                  css = "cgit.css";
> +                  favicon = "favicon.ico";
> +                  js = "cgit.js";
> +                  logo = "cgit.png";
> +                }

Currently, if the user changes the settings from the default, they are no longer served by nginx.
