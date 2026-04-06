From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Mon, 06 Apr 2026 17:05:30 +0000
Message-ID: <494583.rc3040610215@nixpkgs.nixlore.dev>
In-Reply-To: <494583.rc3040321757@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev> <494583.rc3040321757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#discussion_r3040610215
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceph/ceph.nix b/pkgs/by-name/ce/ceph/ceph.nix
> @@ -0,0 +1,402 @@
> [...]
> +  # Mallocs
> +  gperftools ? null,
> +  jemalloc ? null,
> +
> +  # Crypto Dependencies
> +  cryptopp ? null,
> +  nspr ? null,
> +  nss ? null,

None of the code introduced in this PR uses `? null` as far as I know.
All this PR does is [move code from one file to another in a way that both git and GitHub fail to diff properly](https://github.com/NixOS/nixpkgs/pull/494583#issuecomment-4026129037), and so far the only changes introduced are those required to make Ceph 20 work with the new Python version.

I'll go ahead and apply all your change requests, but I do feel like they're a little out of scope ;-)
