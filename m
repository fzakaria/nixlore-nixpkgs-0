From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] selinuxPackages: init; selinux (all): 3.8.1 -> 3.10; selinux-refpolicy: 2.20250213 -> 2.20250923; selinux-sandbox: 3.3 -> 3.10
Date: Wed, 04 Feb 2026 06:35:46 +0000
Message-ID: <485821.rc2762441207@nixpkgs.nixlore.dev>
In-Reply-To: <485821.rc2759615976@nixpkgs.nixlore.dev>
References: <485821@nixpkgs.nixlore.dev> <485821.rc2759615976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485821#discussion_r2762441207
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/selinux-sandbox/package.nix b/pkgs/by-name/se/selinux-sandbox/package.nix
> @@ -43,29 +41,36 @@ stdenv.mkDerivation rec {
>      libselinux
>    ];
>    propagatedBuildInputs = [
> -    pygobject3
> +    python3.pkgs.pygobject3

Looks like libselinux itself is failing cross compilation, but only when Python is enabled (this causes selinux-python to fail too):

```
libselinux> ERROR: noBrokenSymlinks: the symlink /nix/store/asra4g18h6pzfzxv4c17785z1vzcp9fi-libselinux-aarch64-unknown-linux-gnu-3.10-py/lib/python3.13/site-packages/_selinux.cpython-313-x86_64-linux-gnu.so points to a missing target: /nix/store/asra4g18h6pzfzxv4c17785z1vzcp9fi-libselinux-aarch64-unk
nown-linux-gnu-3.10-py/lib/python3.13/site-packages/selinux/_selinux.cpython-313-x86_64-linux-gnu.so       
```

It appears to be symlinking a python library to itself on the wrong arch... debugging.
