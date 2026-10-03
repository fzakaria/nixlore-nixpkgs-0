From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use systemdLibs for DNS, VPN and network servers
Date: Sat, 03 Oct 2026 15:36:08 +0000
Message-ID: <569812.rc4173754392@nixpkgs.nixlore.dev>
In-Reply-To: <569812.r5401466443@nixpkgs.nixlore.dev>
References: <569812@nixpkgs.nixlore.dev> <569812.r5401466443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569812#discussion_r4173754392
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/airgeddon/package.nix b/pkgs/by-name/ai/airgeddon/package.nix
> @@ -80,7 +80,7 @@ let
>      ethtool
>      util-linux
>      ccze
> -    systemd
> +    systemdLibs

i don't think this one is correct. this whole airgeddon thing is just a bash script from what i can tell, and it does use `systemctl` binaries and such (e.g. https://github.com/v1s1t0r1sh3r3/airgeddon/blob/700ad7d63df04e565bcd14d2aec6f935fcec5185/airgeddon.sh#L14032). i think this just needs to use late-bound systemd, and you can drop the `systemdLibs` dependency.

diffoscope output that led me to this conclusion
```console
$ diffoscope --diff-mask '.{32}-airgeddon' /nix/store/yr9cdr595bicww9ca03xkw6wmzhpvpmx-airgeddon-11.52 /nix/store/ag7fvgzipwy2j9dj5hs6i7rn7hyf8d4p-airgeddon-11.52
--- /nix/store/yr9cdr595bicww9ca03xkw6wmzhpvpmx-airgeddon-11.52
+++ /nix/store/ag7fvgzipwy2j9dj5hs6i7rn7hyf8d4p-airgeddon-11.52
│   --- /nix/store/yr9cdr595bicww9ca03xkw6wmzhpvpmx-airgeddon-11.52/bin
├── +++ /nix/store/ag7fvgzipwy2j9dj5hs6i7rn7hyf8d4p-airgeddon-11.52/bin
│ │   --- /nix/store/yr9cdr595bicww9ca03xkw6wmzhpvpmx-airgeddon-11.52/bin/airgeddon
│ ├── +++ /nix/store/ag7fvgzipwy2j9dj5hs6i7rn7hyf8d4p-airgeddon-11.52/bin/airgeddon
│ │ @@ -14,16 +14,16 @@
│ │  PATH=${PATH:+':'$PATH':'}
│ │  PATH=${PATH/':''/nix/store/jdw820xjv4dikzrwvmvd4xl1jw0vrzm6-bully-1.4-00/bin'':'/':'}
│ │  PATH='/nix/store/jdw820xjv4dikzrwvmvd4xl1jw0vrzm6-bully-1.4-00/bin'$PATH
│ │  PATH=${PATH#':'}
│ │  PATH=${PATH%':'}
│ │  export PATH
│ │  PATH=${PATH:+':'$PATH':'}
│ │ +PATH=${PATH/':''/nix/store/gvhdvn542cwd3wr2978nh4ydzp89msq7-systemd-minimal-libs-261.3/bin'':'/':'}
│ │ +PATH='/nix/store/gvhdvn542cwd3wr2978nh4ydzp89msq7-systemd-minimal-libs-261.3/bin'$PATH
│ │ -PATH=${PATH/':''/nix/store/l5hiab3932k2n4d6nirh09mk6xgxp61w-systemd-261.3/bin'':'/':'}
│ │ -PATH='/nix/store/l5hiab3932k2n4d6nirh09mk6xgxp61w-systemd-261.3/bin'$PATH
│ │  PATH=${PATH#':'}
│ │  PATH=${PATH%':'}
│ │  export PATH
│ │  PATH=${PATH:+':'$PATH':'}
│ │  PATH=${PATH/':''/nix/store/mxm24pkzm6icb8m80h29x3g61cb6lkh4-ccze-0.2.1-8/bin'':'/':'}
│ │  PATH='/nix/store/mxm24pkzm6icb8m80h29x3g61cb6lkh4-ccze-0.2.1-8/bin'$PATH
│ │  PATH=${PATH#':'}
│ │ ├── stat {}
│ │ │ @@ -1,7 +1,7 @@
│ │ │
│ │ │ +  Size: 5844             Blocks: 16         IO Block: 4096   regular file
│ │ │ -  Size: 5818             Blocks: 16         IO Block: 4096   regular file
│ │ │  Device: 254,0    Access: (0555/-r-xr-xr-x)  Uid: (    0/    root)   Gid: (    0/    root)
│ │ │
│ │ │  Modify: 1970-01-01 00:00:01.000000000 +0000
```
