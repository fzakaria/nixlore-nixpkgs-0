From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: document deprecation-before-removal guidelines
Date: Sat, 16 May 2026 19:25:30 +0000
Message-ID: <520061.rc3253342869@nixpkgs.nixlore.dev>
In-Reply-To: <520061.patch.7183ddefa5d1@nixpkgs.nixlore.dev>
References: <520061@nixpkgs.nixlore.dev> <520061.patch.7183ddefa5d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520061#discussion_r3253342869
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -676,9 +676,50 @@ If you do need to create this sort of patch file, one way to do so is with git:
> [...]
> +### Deprecation before removal
> +
> +Evaluation-time warnings are the only channel that reliably reaches every user.
> +
> +You should include removals/deprecations into the release notes.
> +
> +**When a replacement exists**, use `warnAlias` in `pkgs/top-level/aliases.nix` to use the replacement while emitting an eval-warning into the users terminal.
> +Keep the alias for at least one full release cycle so that users on stable have time to migrate, then convert it to a `throw`.

A point that has been raised in the past is that for a *fully* staged deprecation cycle in the presence of third‐party packages and modules that try to support both stable and unstable, you actually need the alternative to be available and working in the oldest supported release before you start emitting a warning on unstable. Otherwise, that third‐party code needs to do version detection to avoid emitting warnings for its users on the oldest supported stable release. That stretches it out even longer, though, which exacerbates the problems with manual toil.
