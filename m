From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: document deprecation-before-removal guidelines
Date: Sat, 16 May 2026 19:24:37 +0000
Message-ID: <520061.rc3253341917@nixpkgs.nixlore.dev>
In-Reply-To: <520061.patch.7183ddefa5d1@nixpkgs.nixlore.dev>
References: <520061@nixpkgs.nixlore.dev> <520061.patch.7183ddefa5d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520061#discussion_r3253341917
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -676,9 +676,50 @@ If you do need to create this sort of patch file, one way to do so is with git:
> [...]
> -Before removing a package, one should try to find a new maintainer or fix smaller issues first.
> +If your package is widely used (by other packages, NixOS modules, or end-user configs), give people more warnings before you remove it.
> +
> +### Deprecation before removal
> +
> +Evaluation-time warnings are the only channel that reliably reaches every user.
> +
> +You should include removals/deprecations into the release notes.

I believe that we should actually put far less into the release notes. Anything that the computer can tell you by simply evaluating your configuration is better left out of the release notes unless it’s extremely high‐impact: a programmatic error message is more targeted than a release note could ever be, and the current release notes are so bogged down by things most users will never care about that it discourages reading them for the things that we *can’t* notify people about programmatically. Putting every package drop in them would be a regression.
