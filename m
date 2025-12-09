From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/chrony: add pool support
Date: Tue, 09 Dec 2025 06:15:16 +0000
Message-ID: <469195.rc2601244136@nixpkgs.nixlore.dev>
In-Reply-To: <469195.patch.5d9d6e777000@nixpkgs.nixlore.dev>
References: <469195@nixpkgs.nixlore.dev> <469195.patch.5d9d6e777000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469195#discussion_r2601244136
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ntp/chrony.nix b/nixos/modules/services/networking/ntp/chrony.nix
> @@ -84,6 +96,20 @@ in
> [...]
> +          "iburst"
> +          "offline"
> +        ];
> +        description = ''
> +          Set option for pool directives.
> +
> +          Default is the same as server option. Use `iburst` to rapidly poll on
> +          startup. Use `offline` to prevent polling on startup.

[nitpick] The description for `poolOption` lacks the helpful recommendations that `serverOption` provides. Consider adding similar guidance, such as:
- Recommended use case for "iburst" (e.g., "Recommended if your machine is consistently online")
- Recommended use case for "offline" (e.g., "Recommended if your machine boots offline or is otherwise frequently offline")
```suggestion
          Use "iburst" to rapidly poll on startup. Recommended if your machine
          is consistently online.

          Use "offline" to prevent polling on startup. Recommended if your
          machine boots offline or is otherwise frequently offline.

          Default is the same as server option.
```
