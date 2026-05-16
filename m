From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: document deprecation-before-removal guidelines
Date: Sat, 16 May 2026 19:24:17 +0000
Message-ID: <520061.rc3253341477@nixpkgs.nixlore.dev>
In-Reply-To: <520061.patch.7183ddefa5d1@nixpkgs.nixlore.dev>
References: <520061@nixpkgs.nixlore.dev> <520061.patch.7183ddefa5d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520061#discussion_r3253341477
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md
> @@ -676,9 +676,50 @@ If you do need to create this sort of patch file, one way to do so is with git:
> [...]
> +```
> +
> +**When no replacement exists**, consider adding a `lib.warn` to the package expression for one release before removing it, so users get a heads-up while their system still builds.
> +
> +**When immediate removal is necessary** (e.g., security vulnerability, package already fails to build), go directly to a `throw`.
> +
> +For bigger removals (an entire package set, a widely-used library, a language ecosystem), the **warning phase** matters even more.
> +Post in the [Breaking changes thread on Discourse](https://discourse.nixos.org/t/breaking-changes-announcement-for-unstable/17574) *before* you merge the removal.

There’s already a delay between changes getting merged and reaching the channels. I don’t think notifying people before they can actually adjust their configurations is a good idea in most cases.
