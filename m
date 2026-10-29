From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rocksdb: refactor and update to 11.8.1
Date: Thu, 29 Oct 2026 17:47:00 +0000
Message-ID: <576026.rc4415891284@nixpkgs.nixlore.dev>
In-Reply-To: <576026.patch.afad795f0799@nixpkgs.nixlore.dev>
References: <576026@nixpkgs.nixlore.dev> <576026.patch.afad795f0799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576026#discussion_r4415891284
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6450,60 +6452,11 @@ with pkgs;
> [...]
> -    src = fetchFromGitHub {
> -      owner = "facebook";
> -      repo = pname;
> -      rev = "v${version}";
> -      hash = "sha256-SsDqhjdCdtIGNlsMj5kfiuS3zSGwcxi4KV71d95h7yk=";
> -    };
> -  };
> +  inherit (import ../by-name/ro/rocksdb/versions.nix pkgs)

Can we have these also in `pkgs/by-name/ro/rocksdb_10_10` kind of entries?
