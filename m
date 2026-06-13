From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: document deprecation-before-removal guidelines
Date: Sat, 13 Jun 2026 01:14:40 +0000
Message-ID: <520061.rc3407025766@nixpkgs.nixlore.dev>
In-Reply-To: <520061.patch.7183ddefa5d1@nixpkgs.nixlore.dev>
References: <520061@nixpkgs.nixlore.dev> <520061.patch.7183ddefa5d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520061#discussion_r3407025766
X-GitHub-Login: quantenzitrone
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

does leaving it for one release cycle mean "at least 6 months" or does it also permit "add a warning 2026-05-01 before the release and convert it to a throw 2026-06-01 after the release"?
