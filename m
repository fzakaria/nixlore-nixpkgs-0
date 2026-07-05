From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-26.05] ci: update pinned
Date: Sun, 05 Jul 2026 16:06:06 +0000
Message-ID: <538699.rc3525194931@nixpkgs.nixlore.dev>
In-Reply-To: <538699.patch.eddcb5f22850@nixpkgs.nixlore.dev>
References: <538699@nixpkgs.nixlore.dev> <538699.patch.eddcb5f22850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538699#discussion_r3525194931
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/release.nix b/lib/tests/release.nix
> @@ -9,7 +9,6 @@
>    pkgsBB ? pkgs.pkgsBuildBuild,
>    nix ? pkgs-nixVersions.stable,
>    nixVersions ? [
> -    pkgs-nixVersions.nix_2_28

For `parse` we did:
```diff
- pkgs-nixVersions.nix_2_28
+ pkgs-nixVersions.stable
```

Here, that may not be relevant because we already have `nix ? pkgs-nixVersions.stable` on L10, but I'm not sure whether we'd still want to test `stable` when `nix` is defined as something else?
