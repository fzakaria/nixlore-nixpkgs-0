From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netexec: 1.4.0 -> 1.5.0
Date: Fri, 26 Dec 2025 19:53:40 +0000
Message-ID: <474254.c3693297076@nixpkgs.nixlore.dev>
In-Reply-To: <474254@nixpkgs.nixlore.dev>
References: <474254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474254#issuecomment-3693297076
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to run `nxc` and got this error, most likely an issue with how the file is created maybe it is copied from the store with read only rights maybe ?
```python
[*] Adding missing option 'check_guest_account' in config section 'nxc' to nxc.conf
Traceback (most recent call last):
  File "/nix/store/gyr2p8k637fzsh6fykawck2bzpbra7ng-netexec-1.5.0/bin/.nxc-wrapped", line 6, in <module>
    from nxc.netexec import main
  File "/nix/store/gyr2p8k637fzsh6fykawck2bzpbra7ng-netexec-1.5.0/lib/python3.12/site-packages/nxc/netexec.py", line 15, in <module>
    from nxc.config import nxc_config, nxc_workspace, config_log
  File "/nix/store/gyr2p8k637fzsh6fykawck2bzpbra7ng-netexec-1.5.0/lib/python3.12/site-packages/nxc/config.py", line 30, in <module>
    with open(CONFIG_PATH, "w") as config_file:
         ^^^^^^^^^^^^^^^^^^^^^^
PermissionError: [Errno 13] Permission denied: '/home/username/.nxc/nxc.conf'
```
It's opening this file :
`openat(AT_FDCWD, "/nix/store/gyr2p8k637fzsh6fykawck2bzpbra7ng-netexec-1.5.0/lib/python3.12/site-packages/nxc/config.py", O_RDONLY|O_CLOEXEC) = 3`

Here is the rights I have on the target file :
```
-r-xr-xr-x username users 458 B  1 Sep  2024 nxc.conf
```
