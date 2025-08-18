From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] androidndkPackages_{21,23,24,25,26}: drop
Date: Mon, 18 Aug 2025 06:35:44 +0000
Message-ID: <434649.rc2281424458@nixpkgs.nixlore.dev>
In-Reply-To: <434649.patch.6e959288bbb3@nixpkgs.nixlore.dev>
References: <434649@nixpkgs.nixlore.dev> <434649.patch.6e959288bbb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434649#discussion_r2281424458
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -73,7 +73,7 @@ rec {
>      config = "armv7a-unknown-linux-androideabi";
>      rust.rustcTarget = "armv7-linux-androideabi";
>      androidSdkVersion = "33";

Let's go 35 (Android 15) for all these, this basically defines the _latest_ native ABI level the Android SDK can use and doesn't preclude compatibility.

With 33 or 35 on my relatively recent phone:
```
$ NIXPKGS_ALLOW_UNFREE=1 nom-build -A pkgsCross.aarch64-android-prebuilt.hello
<wait for it>
$ adb push result/bin/hello /data/local/tmp
result/bin/hello: 1 file pushed, 0 skipped. 214.6 MB/s (59032 bytes in 0.000s)
$ adb shell /data/local/tmp/hello
Hello, world!
```
