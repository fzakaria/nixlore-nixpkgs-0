From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsflash: 5.2.5 -> 6.0.1
Date: Sat, 07 Nov 2026 14:06:41 +0000
Message-ID: <581848.rc4502052571@nixpkgs.nixlore.dev>
In-Reply-To: <581848.patch.b55a7e729270@nixpkgs.nixlore.dev>
References: <581848@nixpkgs.nixlore.dev> <581848.patch.b55a7e729270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581848#discussion_r4502052571
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/newsflash/package.nix b/pkgs/by-name/ne/newsflash/package.nix

since #580394 was merged this also needs `aws-lc`, otherwise it fails with
```
  --- stderr

  thread 'main' (3856) panicked at /build/newsflash-6.0.1-vendor/source-registry-0/aws-lc-sys-0.46.0/builder/main.rs:746:9:
  AWS_LC_SYS_USE_SYSTEM=1 requires a system-installed AWS-LC, but none was found.
  Set AWS_LC_SYS_SYSTEM_DIR to point at an install, provide OPENSSL_DIR, or unset AWS_LC_SYS_USE_SYSTEM to build from source.
  Re-run with `-vv` to see why each discovered candidate was rejected.
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
```
