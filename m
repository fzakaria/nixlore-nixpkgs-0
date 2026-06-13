From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: document deprecation-before-removal guidelines
Date: Sat, 13 Jun 2026 02:04:47 +0000
Message-ID: <520061.rc3407156052@nixpkgs.nixlore.dev>
In-Reply-To: <520061.rc3253341477@nixpkgs.nixlore.dev>
References: <520061@nixpkgs.nixlore.dev> <520061.rc3253341477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520061#discussion_r3407156052
X-GitHub-Login: MattSturgeon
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

Depends on the audience. If you're notifying end-users (which `Breaking changes thread on Discourse` is) I agree.

But I could see value in trying to get wider feedback and awareness from contributors, via the relevant matrix rooms and discorse topics. Whether we want to require that extra step is another question, though. Personally, I'd probably forget to do it most of the time.
