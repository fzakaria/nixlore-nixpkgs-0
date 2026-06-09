From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/utils: fix escapeSystemdPath for paths with "." segments
Date: Tue, 09 Jun 2026 18:43:24 +0000
Message-ID: <529688.rc3383036494@nixpkgs.nixlore.dev>
In-Reply-To: <529688.rc3377651239@nixpkgs.nixlore.dev>
References: <529688@nixpkgs.nixlore.dev> <529688.rc3377651239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529688#discussion_r3383036494
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
> @@ -98,26 +98,38 @@ let
> [...]
> +        simplifiedPath =
> +          if components != [ ] then
> +            concatStringsSep "/" components
> +          # An absolute path that reduces to nothing is the root directory.
> +          else if hasPrefix "/" s then
> +            "/"
> +          else
> +            "";

We should have the exact same output as `systemd-escape --path` in all scenarios, which means anything `systemd-escape` errors on is something we should `throw` on as well.
