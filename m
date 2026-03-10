From: "s-and-witch" <s-and-witch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krita: kritarunner should be wrapper just like krita itself
Date: Tue, 10 Mar 2026 05:21:14 +0000
Message-ID: <496797.c4028768812@nixpkgs.nixlore.dev>
In-Reply-To: <496797@nixpkgs.nixlore.dev>
References: <496797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496797#issuecomment-4028768812
X-GitHub-Login: s-and-witch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this override in my local config and it works fine for me: https://git.sandwitch.dev/sand-witch/nixos/src/branch/master/common/nix-conf.nix#L67

It's a copy-paste from the original pacakge definition with an additional `wrapQtApp`.

Here are the full steps to test `kritarunner`:
```sh
;  mkdir kritatest
; cd kritatest
; echo 'def __main__(args): print("hello")' > test.py
; PYTHONPATH="$PWD" kritarunner --script test
```

That will output the following lines:
```
No "haiku" available.
No "macintosh" available.
No "breeze" available.
Set style "fusion"
running: "test" "__main__"
()
        Python path: "/nix/store/vy83c9jgqgb1c8kj88q828fi79b0jgbs-python3.13-sip-6.15.1/lib/python3.13/site-packages:/nix/store/cc9qkj968x46wz4ycp5i2gg988b8c4g0-python3.13-packaging-25.0/lib/python3.13/site-packages:/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/python3.13/site-packages:/nix/store/f3xi0pwk0lsqv918iwzzs6pph9c2s83n-python3.13-setuptools-80.10.1/lib/python3.13/site-packages:/nix/store/dmxc9nqr7d4afvlz17yngmqs7h9na4fa-opencolorio-2.5.1/lib/python3.13/site-packages:/nix/store/01v6bjnvi67p8pa4xjn5yfr1sv9g3yzc-python3.13-dbus-python-1.4.0/lib/python3.13/site-packages:/nix/store/g4p2igpwxdvxlvil1g2ra1d8b08na4di-python3.13-pyqt5-sip-12.17.0/lib/python3.13/site-packages:/nix/store/h307hpl45c9bljdwxlismq2v73zp2vx7-python3.13-pyqt5-5.15.10/lib/python3.13/site-packages:/home/rabbit/kritatest"
Creating engine
Try to import the pykrita module
/nix/store/9s5qqdbfk56zmnxyabdkbl2jpcc7y2g8-krita-unwrapped-5.2.15/lib/krita-python-libs/krita added to PYTHONPATH
hello
```
