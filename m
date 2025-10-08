From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/auto-upgrade: set system.autoUpgrade.dates default value to 04:44
Date: Wed, 08 Oct 2025 12:08:08 +0000
Message-ID: <449587.c3381210714@nixpkgs.nixlore.dev>
In-Reply-To: <449587@nixpkgs.nixlore.dev>
References: <449587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449587#issuecomment-3381210714
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing it make sense to me so that we all need to define that to some sane value, that works on the respective system(s).

But I don't see/dont understand why we need to change the nixpkgs default because "you don't want to define the value" to the values you like.
This would then also mean, that others, that have arranged around the current default then either need to change the value (so same argument that you have) or need to change their arranged values to the new default.

I honestly dont understand the argument why you dont want to set the value if its not fitting for you.

And i have checked if there is a conflict for the current date (which was the argument initially to change it to other more magical values).
```
rg '\<04:40\>'
nixos/modules/tasks/auto-upgrade.nix
95:        default = "04:40";

pkgs/by-name/xt/xterm/sixel-256.support.patch
1:--- xterm-325/graphics.c      2016-05-17 03:04:40.000000000 -0700

```
So IMHO with the current default, there is no direct conflict that is an argument to change the default.

We should please not change default values, because they fit more for your setup.
If there is an valuable argument, that it results in a better, safer or more robust deployment every change should be welcome, but so that you dont need to define a value is not a strong argument to me.
