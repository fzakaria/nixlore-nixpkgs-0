From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fuse2: drop
Date: Sun, 25 Oct 2026 21:10:41 +0000
Message-ID: <578828.rc4372437561@nixpkgs.nixlore.dev>
In-Reply-To: <578828.patch.7323444b4548@nixpkgs.nixlore.dev>
References: <578828@nixpkgs.nixlore.dev> <578828.patch.7323444b4548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578828#discussion_r4372437561
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7415,8 +7415,7 @@ with pkgs;
>        util-linux = util-linuxMinimal;
>      }
>    );
> -  fuse = fuse2;
> -  fuse2 = lowPrio (if stdenv.hostPlatform.isDarwin then macfuse-stubs else fusePackages.fuse_2);
> +  fuse = fuse3;

this may cause problems for out-of-tree users. I'd have preferred just dropping (unversioned) `fuse` attr for a release cycle, but if you want to do this i won't stop you.
