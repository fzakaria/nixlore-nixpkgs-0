From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/guix: refactor substituters options
Date: Mon, 25 May 2026 08:48:04 +0000
Message-ID: <492722.rc3297077131@nixpkgs.nixlore.dev>
In-Reply-To: <492722.patch.6bb01e9a0cae@nixpkgs.nixlore.dev>
References: <492722@nixpkgs.nixlore.dev> <492722.patch.6bb01e9a0cae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492722#discussion_r3297077131
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -16,7 +16,14 @@
> [...]
> +- `programs.pqos-wrapper` module has been deleted
> +  as the corresponding package has been dropped from nixpkgs.
> +
> +- `programs.benchexec.enable = true`
> +  no longer sets `programs.pqos-wrapper.enable = true`
> +  as the corresponding module has been deleted.
> +
> +- Default substituter URLs and keys for Guix (`services.guix.substituters.urls` and `services.guix.authorizedKeys` respectively) are now set in the module's config, making them of the same priority as user-defined values, and accessing `options.services.guix.substituters.urls.default` is no longer necessary.

```suggestion
- Default substituter URLs and keys for Guix (`services.guix.substituters.urls` and `services.guix.authorizedKeys` respectively) are now set in the module's config, making them of the same priority as user-defined values, and accessing things like `options.services.guix.substituters.urls.default` is no longer necessary.
```

Or you can mention `options.services.guix.substituters.authorizedKeys.default` directly.
