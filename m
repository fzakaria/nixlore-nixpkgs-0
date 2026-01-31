From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: howdy & cosmic: cannot disable howdy for cosmic-greeter
Date: Sat, 31 Jan 2026 12:27:03 +0000
Message-ID: <484990.c3828366162@nixpkgs.nixlore.dev>
In-Reply-To: <484990@nixpkgs.nixlore.dev>
References: <484990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484990#issuecomment-3828366162
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you check what's actually in `/etc/pam.d/cosmic-greeter`?

```
# Account management.
account required /nix/store/3ccwp233h2cxk472x9si9vavhbbdngmf-linux-pam-1.7.1/lib/security/pam_unix.so # unix (order 10900)

# Authentication management.
auth optional /nix/store/3ccwp233h2cxk472x9si9vavhbbdngmf-linux-pam-1.7.1/lib/security/pam_unix.so likeauth # unix-early (order 11700)
auth optional /nix/store/c47b1wrg3n0vf3b98chmb6pc134vj6ak-zfs-user-2.4.0/lib/security/pam_zfs_key.so homes=razer/nixos/safe/encrypted # zfs_key (order 11900)
auth optional /nix/store/3ym1nj49pfnyz0y5v52y1jxv7cijv10g-kwallet-pam-6.5.5/lib/security/pam_kwallet5.so # kwallet (order 12100)
auth sufficient /nix/store/3ccwp233h2cxk472x9si9vavhbbdngmf-linux-pam-1.7.1/lib/security/pam_unix.so likeauth try_first_pass # unix (order 12900)
auth required /nix/store/3ccwp233h2cxk472x9si9vavhbbdngmf-linux-pam-1.7.1/lib/security/pam_deny.so # deny (order 13700)

# Password management.
password sufficient /nix/store/3ccwp233h2cxk472x9si9vavhbbdngmf-linux-pam-1.7.1/lib/security/pam_unix.so nullok yescrypt # unix (order 10200)
password optional /nix/store/c47b1wrg3n0vf3b98chmb6pc134vj6ak-zfs-user-2.4.0/lib/security/pam_zfs_key.so homes=razer/nixos/safe/encrypted # zfs_key (order 10400)

# Session management.
session required /nix/store/3ccwp233h2cxk472x9si9vavhbbdngmf-linux-pam-1.7.1/lib/security/pam_env.so conffile=/etc/pam/environment readenv=0 # env (order 10100)
session required /nix/store/3ccwp233h2cxk472x9si9vavhbbdngmf-linux-pam-1.7.1/lib/security/pam_unix.so # unix (order 10200)
session [success=1 default=ignore] /nix/store/3ccwp233h2cxk472x9si9vavhbbdngmf-linux-pam-1.7.1/lib/security/pam_succeed_if.so service = systemd-user # zfs_key-skip-systemd (order 11100)
session optional /nix/store/c47b1wrg3n0vf3b98chmb6pc134vj6ak-zfs-user-2.4.0/lib/security/pam_zfs_key.so homes=razer/nixos/safe/encrypted # zfs_key (order 11200)
session required /nix/store/3ccwp233h2cxk472x9si9vavhbbdngmf-linux-pam-1.7.1/lib/security/pam_limits.so conf=/nix/store/njjhcx1hilj43p0zmwdm8abwf3sqhcvk-limits.conf # limits (order 12200)
session optional /nix/store/3ym1nj49pfnyz0y5v52y1jxv7cijv10g-kwallet-pam-6.5.5/lib/security/pam_kwallet5.so force_run # kwallet (order 12500)
```
