From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: servo
Date: Tue, 02 Sep 2025 13:30:10 +0000
Message-ID: <439547.c3245361371@nixpkgs.nixlore.dev>
In-Reply-To: <439547@nixpkgs.nixlore.dev>
References: <439547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439547#issuecomment-3245361371
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also tried that and failed, but I thought I'd just open an issue to track this better. I'm now trying to build https://github.com/servo/servo/commit/3225d199070a5c632e065357ea494b66289d668e and if that works I suppose we can bump to that.

**Edit:** the build is failing for another reason, now. `mozjs_sys` is trying to [download `mozjs`](https://github.com/servo/mozjs/blob/e0a4ee47e686f581faefb201a6fd73bd4dcd67f0/mozjs-sys/build.rs#L1081-L1082):

```shellSession
       >   --- stderr
       >   Trying to download prebuilt mozjs static library from Github Releases
       >
       >   thread 'main' panicked at /build/servo-0-unstable-2025-07-30-vendor/mozjs_sys-0.137.0-2/build.rs:217:5:
       >   assertion failed: result.status.success()
```

The [`MOZJS_ARCHIVE` env var](https://github.com/servo/mozjs/blob/e0a4ee47e686f581faefb201a6fd73bd4dcd67f0/mozjs-sys/build.rs#L69-L70) can be used to work around this, but I don't know what's the best way to do this.
