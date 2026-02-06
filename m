From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixbld wrong UID assignment according to login.defs
Date: Fri, 06 Feb 2026 21:25:47 +0000
Message-ID: <487759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487759
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixbld` users are user accounts of `nologin` type. Their UID is set by starting from `30001` value.

In a Linux system, as also in NixOS, there is a file `/etc/login.defs` that is defined to manage `login` type user accounts. Its default content is:
```
#
# Min/max values for automatic uid selection in useradd(8)
#
UID_MIN			1000
UID_MAX			60000
# System accounts
SYS_UID_MIN		 500
SYS_UID_MAX		 999
# Extra per user uids
SUB_UID_MIN		  100000
SUB_UID_MAX		600100000
SUB_UID_COUNT		   65536

#
# Min/max values for automatic gid selection in groupadd(8)
#
GID_MIN			1000
GID_MAX			60000
# System accounts
SYS_GID_MIN		 500
SYS_GID_MAX		 999
# Extra per user group ids
SUB_GID_MIN		  100000
SUB_GID_MAX		600100000
SUB_GID_COUNT		   65536
```
It means that all the user accounts between UID 1000 to 60000 are used for automatic uid selection and they are intended for listing user accounts used for logging in.

Since `nixbld` accounts, despite are `nologin` type, they are in the mentioned range, so they wrongly are listed on user account selections, for example, on display managers (i.e., Ly), but they are unusable because of their `nologin` nature.

This should be fixed by assigning `nixbld` UID (and probably `GID`) outside the mentioned ranges above.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/487759
