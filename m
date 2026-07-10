From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hyprland: allow root wrapper to be disabled
Date: Fri, 10 Jul 2026 19:50:28 +0000
Message-ID: <540487.rc3561593722@nixpkgs.nixlore.dev>
In-Reply-To: <540487.patch.7339f58dc43c@nixpkgs.nixlore.dev>
References: <540487@nixpkgs.nixlore.dev> <540487.patch.7339f58dc43c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540487#discussion_r3561593722
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/hyprland.nix b/nixos/modules/programs/wayland/hyprland.nix
> @@ -76,6 +76,15 @@ in
> [...]
> +    rootWrapper.enable = lib.mkEnableOption null // {
> +      description = ''
> +        Whether to wrap the `Hyprland` binary and make it owned by the `root` user, and grant CAP_SYS_NICE.
> +
> +        Replace this if you have issues with certain variables not being set, such as TZDIR.
> +      '';
> +      default = true;
> +    };

This change adds an opt-out, but keeps the wrapper enabled by default. If this PR is intended to resolve the linked TZDIR regression (and it’s marked as closing the issue), the default behavior still drops TZDIR. Either adjust the PR/issue linkage, or implement a fix that preserves timezone handling without requiring users to disable the wrapper.
