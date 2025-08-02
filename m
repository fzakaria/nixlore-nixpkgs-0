From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd_3_6: init 3.6.4
Date: Sat, 02 Aug 2025 19:23:01 +0000
Message-ID: <430436.rc2249366478@nixpkgs.nixlore.dev>
In-Reply-To: <430436.rc2249363327@nixpkgs.nixlore.dev>
References: <430436@nixpkgs.nixlore.dev> <430436.rc2249363327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430436#discussion_r2249366478
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10138,6 +10138,9 @@ with pkgs;
>    etcd = etcd_3_5;
>    etcd_3_4 = callPackage ../servers/etcd/3.4.nix { };
>    etcd_3_5 = callPackage ../servers/etcd/3.5 { };
> +  etcd_3_6 = callPackage ../servers/etcd/3_6 {
> +    buildGoModule = buildGo123Module;

Upstream requires that specific Go version:
https://github.com/etcd-io/etcd/blob/v3.6.4/.go-version

Older versions have the pinning outside the top-level, such as:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/etcd/3.5/default.nix#L3

Override interface is being fixed in these 2 PRs:
- https://github.com/NixOS/nixpkgs/pull/430176
- https://github.com/NixOS/nixpkgs/pull/430420

Thanks for reviewing the PR.
