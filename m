From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_search: init at 0.21.8
Date: Thu, 08 Jan 2026 13:12:19 +0000
Message-ID: <477892.c3723821176@nixpkgs.nixlore.dev>
In-Reply-To: <477892@nixpkgs.nixlore.dev>
References: <477892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477892#issuecomment-3723821176
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pgrx should work on aarch Darwin, we develop on it daily (pg_search maintainer)

Sure, it's not an upstream problem, but a Nixpkgs / Nix problem. See:
- https://github.com/NixOS/nixpkgs/blob/bb60414c903985e5a4833f3403129da68cc6fc4b/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix#L189-L192
- https://github.com/NixOS/nixpkgs/blob/bb60414c903985e5a4833f3403129da68cc6fc4b/pkgs/servers/sql/postgresql/generic.nix#L547-L556

Essentially, `pgrx` needs a running postgres instance, but we can't provide that in the Nix build environment on Darwin.

If you try this PR on darwin, it will give you an evaluation error, because `buildPgrxExtension` is marked broken. It should probably build fine when you do `NIXPKGS_ALLOW_BROKEN=1` (the bug in question only manifests after multiple failed builds), just wanted to know whether that was what was done or something else.
