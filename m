From: "eana" <eana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] context-mode: 1.0.143 -> 1.0.169, install the opencode plugin entry
Date: Fri, 16 Oct 2026 14:26:56 +0000
Message-ID: <567569.rc4295715093@nixpkgs.nixlore.dev>
In-Reply-To: <567569.rc4288220618@nixpkgs.nixlore.dev>
References: <567569@nixpkgs.nixlore.dev> <567569.rc4288220618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567569#discussion_r4295715093
X-GitHub-Login: eana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/context-mode/package.nix b/pkgs/by-name/co/context-mode/package.nix
> @@ -3,50 +3,104 @@
> [...]
>  
> +  # HACK: auto-glob installs every **/SKILL.md, hitting duplicate "context-mode"
> +  # skills under configs/*/skills/ (other agents' bundles) and hard-failing the
> +  # build. Scoped manually to skills/*/ below instead.
> +  # TODO: drop this and the loop if the setup hook gains an exclusion, or
> +  # context-mode stops shipping the duplicates.
> +  dontInstallAgentSkills = 1;
> +

Done
