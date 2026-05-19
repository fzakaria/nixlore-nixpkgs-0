From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins = {tmux-sm, t-smart-tmux-session-manager}: init at 0-unstable-2026-05-14
Date: Tue, 19 May 2026 11:43:51 +0000
Message-ID: <520073.rc3265978675@nixpkgs.nixlore.dev>
In-Reply-To: <520073.patch.c08873b7bd31@nixpkgs.nixlore.dev>
References: <520073@nixpkgs.nixlore.dev> <520073.patch.c08873b7bd31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520073#discussion_r3265978675
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -1056,6 +1056,49 @@ in
> [...]
> +    };
> +    nativeBuildInputs = [ pkgs.makeWrapper ];
> +    rtpFilePath = "main.tmux";
> +    postInstall = ''
> +      chmod +x $out/share/tmux-plugins/tmux-sm/scripts/session-manager
> +      wrapProgram $out/share/tmux-plugins/tmux-sm/scripts/session-manager \
> +        --prefix PATH : ${
> +          with pkgs;

In `postInstall`, the plugin path is hard-coded as `$out/share/tmux-plugins/tmux-sm/...`. `mkTmuxPlugin` already defines `target=$out/share/tmux-plugins/${path}` before running `postInstall`, and other plugins in this file use `$target/...`. Using `$target` avoids duplicating the path and keeps this derivation working if `path` is overridden.
