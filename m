From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/comma: init
Date: Thu, 02 Jul 2026 17:54:39 +0000
Message-ID: <426405.rc3515139729@nixpkgs.nixlore.dev>
In-Reply-To: <426405.patch.f8225c39df44@nixpkgs.nixlore.dev>
References: <426405@nixpkgs.nixlore.dev> <426405.patch.f8225c39df44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426405#discussion_r3515139729
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/comma.nix b/nixos/modules/programs/comma.nix
> @@ -0,0 +1,52 @@
> [...]
> +      bash.interactiveShellInit = lib.mkIf cfg.enableBashIntegration ''
> +        source ${cfg.package}/share/comma/comma-command-not-found.sh
> +      '';
> +      zsh.interactiveShellInit = lib.mkIf cfg.enableZshIntegration ''
> +        source ${cfg.package}/share/comma/comma-command-not-found.sh
> +      '';
> +      fish.interactiveShellInit = ''
> +        source ${cfg.package}/share/comma/comma-command-not-found.fish

```suggestion
        source ${cfg.package}/share/comma/command-not-found.sh
      '';
      zsh.interactiveShellInit = lib.mkIf cfg.enableZshIntegration ''
        source ${cfg.package}/share/comma/command-not-found.sh
      '';
      fish.interactiveShellInit = ''
        source ${cfg.package}/share/comma/command-not-found.fish
```
