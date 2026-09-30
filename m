From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dwl: fix extraSessionCommands
Date: Wed, 30 Sep 2026 22:01:26 +0000
Message-ID: <451077.rc4149758851@nixpkgs.nixlore.dev>
In-Reply-To: <451077.patch.98299631ea92@nixpkgs.nixlore.dev>
References: <451077@nixpkgs.nixlore.dev> <451077.patch.98299631ea92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451077#discussion_r4149758851
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/dwl.nix b/nixos/modules/programs/wayland/dwl.nix
> @@ -59,13 +62,40 @@ in
> [...]
> +        # Export and import environment
> +        systemctl --user import-environment DISPLAY WAYLAND_DISPLAY XDG_SESSION_TYPE XDG_CURRENT_DESKTOP
>          systemctl --user start dwl-session.target
> -        # Start dwl
> -        exec ${lib.getExe cfg.package}
> +
> +        # Launch extraSessionCommands
> +        ${cfg.extraSessionCommands}

I ended up merging https://github.com/NixOS/nixpkgs/pull/563341 in favor of this, because if its simplicity, and because this PR changes the semantics of `extraSessionCommands`: the description states it executes before dwl. Changing that i think should require some action from the user.
