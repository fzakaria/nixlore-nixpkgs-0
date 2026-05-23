From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.btrfs: modernize and migrate to pyproject
Date: Sat, 23 May 2026 15:48:23 +0000
Message-ID: <523001.rc3293058285@nixpkgs.nixlore.dev>
In-Reply-To: <523001.patch.198716e4f5b2@nixpkgs.nixlore.dev>
References: <523001@nixpkgs.nixlore.dev> <523001.patch.198716e4f5b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523001#discussion_r3293058285
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/btrfs/default.nix b/pkgs/development/python-modules/btrfs/default.nix
> @@ -2,20 +2,21 @@
> [...]
>    src = fetchPypi {
> -    inherit pname version;
> +    inherit (finalAttrs) pname version;
>      hash = "sha256-FBmRT/FB3+nhb9BHfZVI1L6nM+zXdYjoy3JVzhetoQs=";
>    };
>  
> -  # no tests (in v12)
> -  doCheck = false;

see: https://github.com/NixOS/nixpkgs/pull/522863#discussion_r3291629573

We either want to remove them or keep them, but we should strive for consistency.
Only blocking to avoid dealing with in in multiple pr.

Lets take the time to makes theses packages right!
