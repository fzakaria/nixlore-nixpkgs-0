From: "trespaul" <trespaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: Rephrase doc-comment of 'legacyPackages'
Date: Sat, 21 Nov 2026 13:14:16 +0000
Message-ID: <565820.rc4652627381@nixpkgs.nixlore.dev>
In-Reply-To: <565820.patch.dc2eef0b0d34@nixpkgs.nixlore.dev>
References: <565820@nixpkgs.nixlore.dev> <565820.patch.dc2eef0b0d34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565820#discussion_r4652627381
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -205,21 +205,33 @@
> [...]
> +        1. The tree structure of the nixpkgs repository (e.g. in
> +          `rustPackages.*` or `pkgsCross.*`) requires strict separation from
> +           the flakes `output.packages` attribute. The children of the
> +           `outputs.packages` flake attribute must follow the schema of
> +           `packages.<system>.<name>`. The `<name>` portion allows no further
> +           nesting, so tree structures would require flattening. The
> +           `outputs.legacyPackages` attribute imposes no such restrictions. See
> +           also <https://github.com/NixOS/nix/commit/3488fa7c6cef487d3f9501e89894f9e632e678db>.

```suggestion
        1. The `outputs.packages` flake attribute must follow the
           `packages.<system>.<name>` schema. By contrast, the nixpkgs
           repository follows a tree structure (e.g. in `rustPackages.*` or
           `pkgsCross.*`). Since the `<name>` portion of `packages` allows
           no further nesting, tree structures would require flattening. The
           `outputs.legacyPackages` attribute avoids this restriction. See also
           <https://github.com/NixOS/nix/commit/3488fa7c6cef487d3f9501e89894f9e632e678db>.
```
(Note the missing space on l. 217.)
