From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] universal-android-debloater: 1.1.2 -> 1.2.0
Date: Sun, 25 Jan 2026 13:41:41 +0000
Message-ID: <480764.c3796681343@nixpkgs.nixlore.dev>
In-Reply-To: <480764@nixpkgs.nixlore.dev>
References: <480764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480764#issuecomment-3796681343
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this bump broke the package because the vendored components were not bumped:

```
$ uad-ng
2026-01-25 14:40:09 WARN  [/build/universal-android-debloater-1.1.2-vendor/winit-0.29.15/src/platform_impl/linux/x11/xdisplay.rs:124] error setting XSETTINGS; Xft options won't reload automatically

thread 'main' (31043) panicked at /build/universal-android-debloater-1.1.2-vendor/wgpu-core-0.19.4/src/instance.rs:521:39:
called `Option::unwrap()` on a `None` value
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
Aborted                    (core dumped) uad-ng
```

Hmm, maybe not, with 1.1.2 I get the same error:

```
$ uad-ng
2026-01-25 14:42:32 WARN  [/build/universal-android-debloater-1.1.2-vendor/winit-0.29.15/src/platform_impl/linux/x11/xdisplay.rs:124] error setting XSETTINGS; Xft options won't reload automatically

thread 'main' (31469) panicked at /build/universal-android-debloater-1.1.2-vendor/wgpu-core-0.19.4/src/instance.rs:521:39:
called `Option::unwrap()` on a `None` value
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
Aborted                    (core dumped) uad-ng
```

Still a bit weird that the vendor directory isn't bumped alongside the program though, no?
