From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Allow meta.problems while preventing internal use of certain kinds
Date: Tue, 23 Jun 2026 19:33:05 +0000
Message-ID: <533376.rc3462417500@nixpkgs.nixlore.dev>
In-Reply-To: <533376.patch.7cc4d7dea884@nixpkgs.nixlore.dev>
References: <533376@nixpkgs.nixlore.dev> <533376.patch.7cc4d7dea884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533376#discussion_r3462417500
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -58,6 +58,32 @@ let
> [...]
> +            description = ''
> +              Attribute path to disallow.
> +            '';
> +          };
> +          options.reason = lib.mkOption {
> +            type = types.nullOr types.str;
> +            default = null;
> +            example = /* because */ "it's dangerous.";

off-topic amusement: nixfmt allows this formatting because it thinks `/* because */` is a treesitter-style language annotation. I guess that means `"it's dangerous"` should get syntax highlighting for `because` 😅
