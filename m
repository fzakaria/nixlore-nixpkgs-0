From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickwit: 0.9.1 -> 0.9.3
Date: Fri, 06 Nov 2026 18:57:58 +0000
Message-ID: <582489.r5805398701@nixpkgs.nixlore.dev>
In-Reply-To: <582489@nixpkgs.nixlore.dev>
References: <582489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582489#pullrequestreview-5805398701
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] FOD hashes match
- [ ] builds
- [ ] runs post-build
- [ ] nixosTests

Unable to build it at this time.
>  \> thread 'main' (9316) panicked at cargo-auditable/src/rustc_wrapper.rs:35:10:
     > rustc was terminated by a deadly signal
     > note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
     > error: could not compile `quickwit-serve` (lib)

OOMd on my 64GB system. 

> [!NOTE]
> [This package will most likely break in a few days once staging is merged](https://hydra.nixos.org/build/351725682). This is because several common Rust libraries are being forcefully devendored to improve our security posture. These include zstd, aws-lc, and some others. The patches to fix are relatively simple, just add pkg-config and the libraries the build complains about.
