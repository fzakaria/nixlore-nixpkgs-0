From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkKops: use lib.extendMkDerivation
Date: Thu, 12 Feb 2026 18:32:21 +0000
Message-ID: <489533.rc2800449973@nixpkgs.nixlore.dev>
In-Reply-To: <489533.patch.4ed71b972d68@nixpkgs.nixlore.dev>
References: <489533@nixpkgs.nixlore.dev> <489533.patch.4ed71b972d68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489533#discussion_r2800449973
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kops/default.nix b/pkgs/applications/networking/cluster/kops/default.nix
> @@ -6,66 +6,70 @@
> [...]
> -        "rev"
> -      ];
> -    in
> -    buildGoModule {
> -      pname = "kops";
> -      inherit version;
> +  generic = lib.extendMkDerivation {
> +    constructDrv = buildGoModule;

[nit] I would recommend moving the builder to a seperate file, mainly so it's easier to read.
