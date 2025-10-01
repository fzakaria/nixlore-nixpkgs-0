From: "martinfarnan" <martinfarnan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: picoscope: Unsupported device
Date: Wed, 01 Oct 2025 07:08:11 +0000
Message-ID: <429209.c3355027696@nixpkgs.nixlore.dev>
In-Reply-To: <429209@nixpkgs.nixlore.dev>
References: <429209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429209#issuecomment-3355027696
X-GitHub-Login: martinfarnan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested the new update with a PicoScope 3206B. It is now working for me (7.2.6.7136 X64 - Early Access)

The steps I followed were:
(using the instructions from https://nixos.wiki/wiki/Nixpkgs/Create_and_debug_packages).

```
mkdir -p ~/tmpdev && cd ~/tmpdev
git clone --depth=1 https://github.com/nixos/nixpkgs
export NIXPKGS=~/tmpdev/nixpkgs
ls $NIXPKGS
export NIXPKGS_ALLOW_UNFREE=1
nix-build $NIXPKGS -A picoscope
cd result/bin; ./picoscope
```
Does this work for you ?  

(actually, upon rereading the bug.... you already did this...hence the bug!...)

Looking at the new code, it does seem that the correct modules are being installed.

I think some additional debug information might be useful.... e.g. output of dmesg, check if your in the right groups (I think plugdev group is needed ?, also try wheel group (sudo) as a test to see if that helps....)

When it build also check if you see the libps2000a files are created ? (I see only the libps3000a files, I wonder if it is suppose to be smart enough to only download the ones needed for the scope attached ?).    

I would be great if someone has a 4000 or 5000 series to check if they work.
