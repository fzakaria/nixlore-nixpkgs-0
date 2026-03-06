From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_mrustc:_0.11.2_=E2=86=92_0.12.0_and_update_mrus?= =?utf-8?q?tc-bootstrap?=
Date: Fri, 06 Mar 2026 12:40:48 +0000
Message-ID: <495577.rc2895575148@nixpkgs.nixlore.dev>
In-Reply-To: <495577.patch.840f71cca5bb@nixpkgs.nixlore.dev>
References: <495577@nixpkgs.nixlore.dev> <495577.patch.840f71cca5bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495577#discussion_r2895575148
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mrustc/bootstrap.nix b/pkgs/development/compilers/mrustc/bootstrap.nix

```suggestion
    "LLVM_CONFIG=${llvm_20.dev}/bin/llvm-config"
```
This should probably also be uncommented. (edit: Thanks GitHub for not rendering the suggestion correctly…)

Also, should this stick to LLVM 20? That's the version upstream rustc was built with; see this version from rustup:
```
~> rustc +1.90.0 --version --verbose
rustc 1.90.0 (1159e78c4 2025-09-14)
binary: rustc
commit-hash: 1159e78c4747b02ef996e55082b704c09b970588
commit-date: 2025-09-14
host: x86_64-unknown-linux-gnu
release: 1.90.0
LLVM version: 20.1.8
```

As far as I'm aware, rustc *generally* tries to be a little flexible with LLVM versions for use cases like distros, but LLVM 20 is probably the *most* likely to consistently work. If LLVM 22 seems to work it's probably fine though.
