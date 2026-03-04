From: "haenoe" <haenoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpf-linker: 0.9.15 -> 0.10.3
Date: Wed, 04 Mar 2026 11:59:27 +0000
Message-ID: <495824.rc2883412126@nixpkgs.nixlore.dev>
In-Reply-To: <495824@nixpkgs.nixlore.dev>
References: <495824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495824#discussion_r2883412126
X-GitHub-Login: haenoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bp/bpf-linker/override-libllvm-location.patch b/pkgs/by-name/bp/bpf-linker/override-libllvm-location.patch
> @@ -0,0 +1,60 @@
> [...]
> +-        .ok_or_else(|| {
> +-            anyhow!(
> +-                "llvm-config location has no parent: {}",
> +-                llvm_config.display()
> +-            )
> +-        })?
> +-        .join("lib");
> ++    // Upstream uses `PATH` (through `llvm-config)`) and `LLVM_PREFIX` to determine the path of

Does this explanation suffice? Should I document more in the `package.nix`?
