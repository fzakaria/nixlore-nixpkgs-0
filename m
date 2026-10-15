From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] context-mode: 1.0.143 -> 1.0.169, install the opencode plugin entry
Date: Thu, 15 Oct 2026 20:59:32 +0000
Message-ID: <567569.rc4288220618@nixpkgs.nixlore.dev>
In-Reply-To: <567569.patch.e6453a99006e@nixpkgs.nixlore.dev>
References: <567569@nixpkgs.nixlore.dev> <567569.patch.e6453a99006e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567569#discussion_r4288220618
X-GitHub-Login: SuperSandro2000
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

bla bla

```suggestion
  # the default globing finds to many skill files that are not supposed to be installed
  dontInstallAgentSkills = 1;

```
