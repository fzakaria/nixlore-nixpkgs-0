From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontc: 0.3.0 -> 0.3.2
Date: Wed, 03 Dec 2025 02:39:53 +0000
Message-ID: <458826.rc2583432848@nixpkgs.nixlore.dev>
In-Reply-To: <458826.patch.301b3dc46222@nixpkgs.nixlore.dev>
References: <458826@nixpkgs.nixlore.dev> <458826.patch.301b3dc46222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458826#discussion_r2583432848
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fontc/Cargo.lock b/pkgs/by-name/fo/fontc/Cargo.lock
> @@ -19,19 +10,13 @@ checksum = "320119579fcad9c21884f5c4861d16174d0e06250625266f50fe6898340abefa"
>  
>  [[package]]
>  name = "aho-corasick"
> -version = "1.1.3"
> +version = "1.1.4"

**note (non-blocking):**

Since [upstream](https://github.com/googlefonts/fontc/pull/1723) does not save `Cargo.lock` in the repository, I suggest we switch to `fetchCrate` for the next update.

ref: `https://github.com/NixOS/nixpkgs/issues/327064`

```console
> curl -OL https://crates.io/api/v1/crates/fontc/0.3.2/download
> tar xvf download
fontc-0.3.2/.cargo_vcs_info.json
fontc-0.3.2/Cargo.lock
fontc-0.3.2/Cargo.toml
fontc-0.3.2/Cargo.toml.orig
fontc-0.3.2/README.md
fontc-0.3.2/build.rs
fontc-0.3.2/src/args.rs
fontc-0.3.2/src/error.rs
fontc-0.3.2/src/lib.rs
fontc-0.3.2/src/main.rs
fontc-0.3.2/src/timing.rs
fontc-0.3.2/src/work.rs
fontc-0.3.2/src/workload.rs
```

Relevant package maintainers will be more able to merge automated PRs from [nixpkgs-update](https://nixpkgs-update-logs.nix-community.org/fontc/) using `nixpkgs-merge-bot`.
