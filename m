From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tmux: use idempotent new-session to avoid duplicate sessions
Date: Sat, 06 Dec 2025 06:13:21 +0000
Message-ID: <468337.rc2594593659@nixpkgs.nixlore.dev>
In-Reply-To: <468337.patch.b3b1a8537051@nixpkgs.nixlore.dev>
References: <468337@nixpkgs.nixlore.dev> <468337.patch.b3b1a8537051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468337#discussion_r2594593659
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/tmux.nix b/nixos/modules/programs/tmux.nix
> @@ -29,7 +29,10 @@ let
>      setw -g pane-base-index ${toString cfg.baseIndex}
>      set  -g history-limit   ${toString cfg.historyLimit}
>  
> -    ${optionalString cfg.newSession "new-session"}
> +    # Use -A to make new-session idempotent: attach if session "0" exists,
> +    # otherwise create it. This prevents duplicate sessions when multiple
> +    # configs (e.g., system and user) both enable newSession.
> +    ${optionalString cfg.newSession "new-session -A -s 0"}

Should use the same text block under the condition as the HM PR imo. Wouldn't want the comment in a config that doesn't use the functionality.
