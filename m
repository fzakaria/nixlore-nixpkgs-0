From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: servo
Date: Wed, 22 Oct 2025 10:00:37 +0000
Message-ID: <439547.c3431491977@nixpkgs.nixlore.dev>
In-Reply-To: <439547@nixpkgs.nixlore.dev>
References: <439547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439547#issuecomment-3431491977
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also tried that and failed, but I thought I'd just open an issue to track this better. I'm now trying to build [servo/servo@3225d19](https://github.com/servo/servo/commit/3225d199070a5c632e065357ea494b66289d668e) and if that works I suppose we can bump to that.
> 
> **Edit:** the build is failing for another reason, now. `mozjs_sys` is trying to [download `mozjs`](https://github.com/servo/mozjs/blob/e0a4ee47e686f581faefb201a6fd73bd4dcd67f0/mozjs-sys/build.rs#L1081-L1082):
> 
>        >   --- stderr
>        >   Trying to download prebuilt mozjs static library from Github Releases
>        >
>        >   thread 'main' panicked at /build/servo-0-unstable-2025-07-30-vendor/mozjs_sys-0.137.0-2/build.rs:217:5:
>        >   assertion failed: result.status.success()
> 
> The [`MOZJS_ARCHIVE` env var](https://github.com/servo/mozjs/blob/e0a4ee47e686f581faefb201a6fd73bd4dcd67f0/mozjs-sys/build.rs#L69-L70) can be used to work around this, but I don't know what's the best way to do this.

The error isn't actually the download failing, but the build it then attempts which is also failing. It's pretty bad to see at first, but mozjs-sys logs stderr first and then stdout. stdout is irrelevant, so scroll high up to see the stderr output that actually tells you why the assertion failed. I have fixed all mozjs-sys failures in https://github.com/NixOS/nixpkgs/pull/453957#discussion_r2451260950 and https://github.com/NixOS/nixpkgs/pull/453957#discussion_r2451263485.
