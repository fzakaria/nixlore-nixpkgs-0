From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shiki: init at 0.8.2
Date: Thu, 30 Jul 2026 01:38:12 +0000
Message-ID: <546353.rc3679274350@nixpkgs.nixlore.dev>
In-Reply-To: <546353.patch.15ef2749417c@nixpkgs.nixlore.dev>
References: <546353@nixpkgs.nixlore.dev> <546353.patch.15ef2749417c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546353#discussion_r3679274350
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shiki/package.nix b/pkgs/by-name/sh/shiki/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  # Cargo.lock has no git dependencies, but cargoLock.lockFile still isn't
> +  # usable here: it reads the lockfile out of `src` at *evaluation* time,
> +  # which needs `src` (a fetchFromGitHub derivation) already realized, i.e.
> +  # import-from-derivation — nixpkgs' PR eval CI runs with
> +  # allow-import-from-derivation=false and fails 3/3 platforms with
> +  # "source.drv is not valid" for exactly this reason. cargoHash instead
> +  # defers reading Cargo.lock to build time (inside fetchCargoVendor's own
> +  # build script), which eval never needs to see into.

```suggestion
```
`cargoHash` is the standard here, so this block doesn't need to be in the file
