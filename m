From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add millennium package
Date: Wed, 04 Feb 2026 21:18:06 +0000
Message-ID: <487045.rc2766015890@nixpkgs.nixlore.dev>
In-Reply-To: <487045.r3753353633@nixpkgs.nixlore.dev>
References: <487045@nixpkgs.nixlore.dev> <487045.r3753353633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487045#discussion_r2766015890
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -66,25 +70,74 @@ in
> [...]
> +                  fi
> +                '';
>            }
>            // lib.optionalAttrs (cfg.gamescopeSession.enable && gamescopeCfg.capSysNice) {
>              buildFHSEnv = pkgs.buildFHSEnv.override {
>                # use the setuid wrapped bubblewrap
>                bubblewrap = "${config.security.wrapperDir}/..";
> +              targetPkgs = p: [ p.millennium ];

The targetPkgs assignment on line 140 unconditionally adds p.millennium even when cfg.millennium.enable is false. This should be conditional: `targetPkgs = p: lib.optionals cfg.millennium.enable [ p.millennium ];` Otherwise, millennium will be included in the FHS environment even when the feature is disabled.
```suggestion
              targetPkgs = p: lib.optionals cfg.millennium.enable [ p.millennium ];
```
