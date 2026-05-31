From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustPlatform.cargoAuditHook: init, run by default
Date: Sun, 31 May 2026 07:32:27 +0000
Message-ID: <458881.rc3329868459@nixpkgs.nixlore.dev>
In-Reply-To: <458881.patch.0208aab9b45d@nixpkgs.nixlore.dev>
References: <458881@nixpkgs.nixlore.dev> <458881.patch.0208aab9b45d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458881#discussion_r3329868459
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rust-advisory-db/package.nix b/pkgs/by-name/ru/rust-advisory-db/package.nix

It's unusual for a FOD to be a top-level attribute, so that may be tripping up [NPV-164](https://github.com/NixOS/nixpkgs-vet/wiki/NPV-164)  
_(do we consider FODs to be "packages" in the normal sense? Should they be excempt from NPV-164? Should `strictDeps` be set by `fetchFromGitHub` itself, instead of at the call-site?) cc @mdaniels5757_

> - Attribute `pkgs.rust-advisory-db` is a new package with `strictDeps` unset or set to `false`.
>   Please enable `strictDeps = true;` in pkgs/by-name/ru/rust-advisory-db/package.nix.
>  (NPV-164)

Either way, it should be safe to satisfy nixpkgs-vet by specifying `strictDeps` here. I'd strongly prefer not to merge with [red CI](https://github.com/NixOS/nixpkgs/actions/runs/26703866338/job/78701458386?pr=458881#step:6:189).
