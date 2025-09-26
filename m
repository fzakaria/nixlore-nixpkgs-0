From: "carlosedp" <carlosedp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Implement WSL detection on `pkgs.stdenv.hostPlatform` (`inspect.nix`)
Date: Fri, 26 Sep 2025 15:40:20 +0000
Message-ID: <446380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446380
X-GitHub-Login: carlosedp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similarly to `isDarwin`, `isLinux`, etc, it would be good to have a bool like `isWSL` or `isWSL2` to implement logic when the Linux distro is running on Windows WSL2.

To detect this there are some methods:

Read kernel version which contains `microsoft` and `WSL2` strings:

```sh
❯ uname -a
Linux Win11PC 6.6.87.2-microsoft-standard-WSL2 #1 SMP PREEMPT_DYNAMIC Thu Jun  5 18:30:46 UTC 2025 x86_64 x86_64 x86_64 GNU/Linux
```

Detect filesystem file:

```sh
❯ ll /proc/sys/fs/binfmt_misc/WSLInterop
Permissions Size User Date Modified Name
.rw-r--r--     0 root 25 Sep 20:22  󰡯 /proc/sys/fs/binfmt_misc/WSLInterop
```

Another detection thru filesystem:

```sh
❯ ll /usr/lib/wsl/lib
Permissions   Size User Date Modified Name
.r-xr-xr-x   783Ki root 20 Oct  2023   libd3d12.so*
.r-xr-xr-x   6.6Mi root 20 Oct  2023   libd3d12core.so*
.r-xr-xr-x   920Ki root 31 Mar  2024   libdxcore.so*
...
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/446380
