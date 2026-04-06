From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llrCUDA: init at 4.0.0
Date: Mon, 06 Apr 2026 18:52:41 +0000
Message-ID: <491184.rc3041108614@nixpkgs.nixlore.dev>
In-Reply-To: <491184.patch.888db0f1bcff@nixpkgs.nixlore.dev>
References: <491184@nixpkgs.nixlore.dev> <491184.patch.888db0f1bcff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491184#discussion_r3041108614
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llrCUDA/package.nix b/pkgs/by-name/ll/llrCUDA/package.nix

Generally these shouldn't be necessary for builds from source.

The build system should link against the relevant libraries and include DT_NEEDED/RPATH entries, so `autoPatchelfHook` shouldn't be necessary.

As for `autoAddDriverRunpath`, that also shouldn't be necessary so long as the build system is correctly linking against the stubs we provide in `cuda_cudart` -- we have a hook that replaces RPATH entries for the stubs with the correct driver path.
