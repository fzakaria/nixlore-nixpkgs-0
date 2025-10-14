From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix compiler-rt builds for Android
Date: Tue, 14 Oct 2025 09:13:33 +0000
Message-ID: <431477.c3400866766@nixpkgs.nixlore.dev>
In-Reply-To: <431477@nixpkgs.nixlore.dev>
References: <431477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431477#issuecomment-3400866766
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased on staging.

I'm getting the same error (`find: '/nix/store/2l6af4zwdkpwsjn0x4a0k3ylmgkjabcs-compiler-rt-aarch64-unknown-linux-android-21.1.2-dev': No such file or directory`), but the build results seem to be there.

```console
$ nix build --file default.nix pkgsCross.aarch64-android.llvmPackages.compiler-rt-libc
$ tree result/
result/
└── lib
    └── linux
        ├── libclang_rt.builtins-aarch64-android.a
        └── libclang_rt.profile-aarch64-android.a

$ nix build --file default.nix pkgsCross.aarch64-android.llvmPackages.compiler-rt-no-libc
$ tree result/
result/
└── lib
    ├── libgcc.a -> linux/libclang_rt.builtins-aarch64-android.a
    └── linux
        └── libclang_rt.builtins-aarch64-android.a
```
