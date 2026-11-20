From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinocchio, python3Packages.pinocchio: honour casadiSupport and collisionSupport
Date: Fri, 20 Nov 2026 21:30:40 +0000
Message-ID: <590967.c7051093588@nixpkgs.nixlore.dev>
In-Reply-To: <590967@nixpkgs.nixlore.dev>
References: <590967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590967#issuecomment-7051093588
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hum, there is only a duplicated coal difference:
```shell
$ nix eval github:NixOS/nixpkgs/master#python3Packages.pinocchio
«derivation /nix/store/yp9m35msr8w157hf1wy7r437py14khrz-py-pinocchio-4.1.0.drv»
$ nix eval github:NixOS/nixpkgs/refs/pull/590967/merge#python3Packages.pinocchio
«derivation /nix/store/3456xijhm7x0dkr2k25fsx4gfg55vlhg-py-pinocchio-4.1.0.drv»
$ nix-diff /nix/store/yp9m35msr8w157hf1wy7r437py14khrz-py-pinocchio-4.1.0.drv /nix/store/3456xijhm7x0dkr2k25fsx4gfg55vlhg-py-pinocchio-4.1.0.drv
```
```diff
--- /nix/store/yp9m35msr8w157hf1wy7r437py14khrz-py-pinocchio-4.1.0.drv
+++ /nix/store/3456xijhm7x0dkr2k25fsx4gfg55vlhg-py-pinocchio-4.1.0.drv
• pinocchio-4.1.0.drv
  Environment:
    propagatedBuildInputs:
-       /nix/store/2vpkggqiw6ai71v7d1ipkczdza55c6dj-boost-1.91.0-dev /nix/store/q1a5f3inaj25jn1yfz236fxzqwr2m3ar-coal-3.0.4-dev /nix/store/ri24iw3ycrzw4nfwh4r9b7vlx8bffkg3-console-bridge-1.0.2 /nix/store/nqp37j9q1mfqlzs1w4l2d70zngbg1ldy-eigen-3.4.1 /nix/store/4awf1yf02v47yz652kqkbvm74crjq4l7-urdfdom-6.0.0 /nix/store/q1a5f3inaj25jn1yfz236fxzqwr2m3ar-coal-3.0.4-dev /nix/store/z0bh6is3lyc7nkbazgkj4dwc3m8ksac1-casadi-3.8.1
+       /nix/store/2vpkggqiw6ai71v7d1ipkczdza55c6dj-boost-1.91.0-dev /nix/store/ri24iw3ycrzw4nfwh4r9b7vlx8bffkg3-console-bridge-1.0.2 /nix/store/nqp37j9q1mfqlzs1w4l2d70zngbg1ldy-eigen-3.4.1 /nix/store/4awf1yf02v47yz652kqkbvm74crjq4l7-urdfdom-6.0.0 /nix/store/q1a5f3inaj25jn1yfz236fxzqwr2m3ar-coal-3.0.4-dev /nix/store/z0bh6is3lyc7nkbazgkj4dwc3m8ksac1-casadi-3.8.1
Environment:
  propagatedBuildInputs:
-     /nix/store/si7g0d31ky4h8lfmki03ssf5g78vzdp9-casadi-3.8.1 /nix/store/yh1by6l1f60612mmcm6s2zvkr34yi173-py-coal-3.0.4-dev /nix/store/2vpkggqiw6ai71v7d1ipkczdza55c6dj-boost-1.91.0-dev /nix/store/q1a5f3inaj25jn1yfz236fxzqwr2m3ar-coal-3.0.4-dev /nix/store/ri24iw3ycrzw4nfwh4r9b7vlx8bffkg3-console-bridge-1.0.2 /nix/store/nqp37j9q1mfqlzs1w4l2d70zngbg1ldy-eigen-3.4.1 /nix/store/4awf1yf02v47yz652kqkbvm74crjq4l7-urdfdom-6.0.0 /nix/store/q1a5f3inaj25jn1yfz236fxzqwr2m3ar-coal-3.0.4-dev /nix/store/z0bh6is3lyc7nkbazgkj4dwc3m8ksac1-casadi-3.8.1 /nix/store/wvjljh9jr11ip3mc0zl7fyw6f8h0ir9r-pinocchio-4.1.0
+     /nix/store/si7g0d31ky4h8lfmki03ssf5g78vzdp9-casadi-3.8.1 /nix/store/yh1by6l1f60612mmcm6s2zvkr34yi173-py-coal-3.0.4-dev /nix/store/2vpkggqiw6ai71v7d1ipkczdza55c6dj-boost-1.91.0-dev /nix/store/ri24iw3ycrzw4nfwh4r9b7vlx8bffkg3-console-bridge-1.0.2 /nix/store/nqp37j9q1mfqlzs1w4l2d70zngbg1ldy-eigen-3.4.1 /nix/store/4awf1yf02v47yz652kqkbvm74crjq4l7-urdfdom-6.0.0 /nix/store/q1a5f3inaj25jn1yfz236fxzqwr2m3ar-coal-3.0.4-dev /nix/store/z0bh6is3lyc7nkbazgkj4dwc3m8ksac1-casadi-3.8.1 /nix/store/rcqvgn912r9p6s9hrnidbw7xlfaxa6rl-pinocchio-4.1.0
```

Maybe a flaky test ? I'll run it too.
