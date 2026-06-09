From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/utils: fix escapeSystemdPath for paths with "." segments
Date: Tue, 09 Jun 2026 03:18:06 +0000
Message-ID: <529688.rc3377651239@nixpkgs.nixlore.dev>
In-Reply-To: <529688.patch.8f68c76d48e7@nixpkgs.nixlore.dev>
References: <529688@nixpkgs.nixlore.dev> <529688.patch.8f68c76d48e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529688#discussion_r3377651239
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

Are there any valid scenarios where this can happen? Or should this be an error?
