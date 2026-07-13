From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-artisan: init at 0-unstable-2025-12-08
Date: Mon, 13 Jul 2026 22:08:51 +0000
Message-ID: <526144.rc3574498981@nixpkgs.nixlore.dev>
In-Reply-To: <526144.patch.ff7e147c1877@nixpkgs.nixlore.dev>
References: <526144@nixpkgs.nixlore.dev> <526144.patch.ff7e147c1877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526144#discussion_r3574498981
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zs/zsh-artisan/package.nix b/pkgs/by-name/zs/zsh-artisan/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    owner = "jessarcher";
> +    repo = "zsh-artisan";
> +    rev = "4063d53fd310f715c7a8fb7d4e133812ef0b3128";
> +    hash = "sha256-O0Tn9zQWR0i7UWJ9VtOvxjqpqz9Sj7aKogdHZSOATC0=";
> +  };
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;

I'd be minded to agree with @drupol that these feel awkward directly next to `installPhase`. I'd personally consider move them to the very start of the derivation (before `pname`), where he suggested (after `version`), or even just add a blank line before getting to the "phases":

```suggestion
  __structuredAttrs = true;
  strictDeps = true;

```

I think most would agree that "phases" (and lines of build script in general) usually read better when separated from "config" (like `__structuredAttrs`) and "metadata" (like `version`).

However, the "attr order" discussion has already run it's course. Therefore, I'll merge this now, as is. If you (or anyone, I suppose) want to apply any cleanup, consider doing so in a future PR 🙂
