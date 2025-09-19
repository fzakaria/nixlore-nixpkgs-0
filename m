From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostty{,-bin}: 1.1.3 -> 1.2.0
Date: Fri, 19 Sep 2025 06:31:37 +0000
Message-ID: <443221.c3310795912@nixpkgs.nixlore.dev>
In-Reply-To: <443221@nixpkgs.nixlore.dev>
References: <443221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443221#issuecomment-3310795912
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [ghostty-org/ghostty#8765](https://github.com/ghostty-org/ghostty/pull/8765) should in _theory_ fix the compiler crash. If you're still experiencing it reliably, feel free to give it a whirl

I tried the patch on my threadripper (64 physical cores) and I get the same result. Tried both applying it here and just building `main` through the flake.

This is the part of the output that looks interesting to me:
```
/nix/store/jb7n26fqzkbvqqwz0wm69gx0rm4cw9lg-zig-0.14.1/bin/zig build-exe @/build/source/.zig-cache/args/f4364360f663af42d96b9f6375c747159999ae83b05e01ca3b73f400fdc4b403 
install
+- install ghostty
   +- zig build-exe ghostty ReleaseFast native-native failure
error: the following command terminated unexpectedly:
/nix/store/jb7n26fqzkbvqqwz0wm69gx0rm4cw9lg-zig-0.14.1/bin/zig build-exe @/build/source/.zig-cache/args/f4364360f663af42d96b9f6375c747159999ae83b05e01ca3b73f400fdc4b403 
Build Summary: 158/161 steps succeeded; 1 failed
install transitive failure
+- install ghostty transitive failure
   +- zig build-exe ghostty ReleaseFast native-native failure
error: the following build command failed with exit code 1:
/build/source/.zig-cache/o/47a5fa66fb4ed0ded54b648487b6c39f/build /nix/store/jb7n26fqzkbvqqwz0wm69gx0rm4cw9lg-zig-0.14.1/bin/zig /nix/store/jb7n26fqzkbvqqwz0wm69gx0rm4cw9lg-zig-0.14.1/lib/zig /build/source /build/source/.zig-cache /build/tmp.eW4Ezstsb7 --seed 0x907acb67 -Zc630bb5e0dac92af -Dcpu=baseline -Doptimize=ReleaseFast --color off --system -Dversion-string=1.2.1-b9a5cad-nix -Dgtk-x11=true -Dgtk-wayland=true -Dstrip=true --verbose
```
Feel free to reach out if you want me to test something else @pluiedev
