From: "Sciencentistguy" <Sciencentistguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Proxmox-LXC container fails to activate
Date: Fri, 12 Jun 2026 10:35:33 +0000
Message-ID: <529888.c4690300793@nixpkgs.nixlore.dev>
In-Reply-To: <529888@nixpkgs.nixlore.dev>
References: <529888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529888#issuecomment-4690300793
X-GitHub-Login: Sciencentistguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related, I think: my /etc/pam.d is not being generated properly:
```
file chfn
file chpasswd
file chsh
file groupadd
file groupdel
file groupmems
file groupmod
file login
file other
file passwd
file runuser
file runuser-l
file sshd
file su
# Account management.
account required /nix/store/6rkgcwb98qy9ik9yvxa0kf0zzz9fj9dv-linux-pam-1.7.1/lib/security/pam_unix.so # unix (order 11000)

# Authentication management.
auth sufficient /nix/store/6rkgcwb98qy9ik9yvxa0kf0zzz9fj9dv-linux-pam-1.7.1/lib/security/pam_rootok.so # rootok (order 10200)
auth required /nix/store/6rkgcwb98qy9ik9yvxa0kf0zzz9fj9dv-linux-pam-1.7.1/lib/security/pam_faillock.so # faillock (order 10400)
auth sufficient /nix/store/6rkgcwb98qy9ik9yvxa0kf0zzz9fj9dv-linux-pam-1.7.1/lib/security/pam_unix.so likeauth try_first_pass # unix (order 11700)
auth required /nix/store/6rkgcwb98qy9ik9yvxa0kf0zzz9fj9dv-linux-pam-1.7.1/lib/security/pam_deny.so # deny (order 12500)

# Password management.
password sufficient /nix/store/6rkgcwb98qy9ik9yvxa0kf0zzz9fj9dv-linux-pam-1.7.1/lib/security/pam_unix.so nullok yescrypt # unix (order 10200)

# Session management.
session required /nix/store/6rkgcwb98qy9ik9yvxa0kf0zzz9fj9dv-linux-pam-1.7.1/lib/security/pam_env.so conffile=/etc/pam/environment readenv=0 # env (order 10100)
session required /nix/store/6rkgcwb98qy9ik9yvxa0kf0zzz9fj9dv-linux-pam-1.7.1/lib/security/pam_unix.so # unix (order 10200)
session optional /nix/store/6rkgcwb98qy9ik9yvxa0kf0zzz9fj9dv-linux-pam-1.7.1/lib/security/pam_xauth.so systemuser=99 xauthpath=/nix/store/mlgwzp7y6nmxryn806l7jadpz71pwj9z-xauth-1.1.5/bin/xauth # xauth (order 12100)
file sudo
# Account management.
account required /nix/store/6rkgcwb98qy9ik9yvxa0kf0zzz9fj9dv-linux-pam-1.7.1/lib/security/pam_unix.so # unix (order 11000)

# Authentication management.
auth sufficient /nix/store/6rkgcwb98qy9ik9yvxa0kf0zzz9fj9dv-linux-pam-1.7.1/lib/security/pam_unix.so likeauth try_first_pass # unix (order 11700)
auth required /nix/store/6rkgcwb98qy9ik9yvxa0kf0zzz9fj9dv-linux-pam-1.7.1/lib/security/pam_deny.so # deny (order 12500)

# Password management.
password sufficient /nix/store/6rkgcwb98qy9ik9yvxa0kf0zzz9fj9dv-linux-pam-1.7.1/lib/security/pam_unix.so nullok yescrypt # unix (order 10200)

# Session management.
session required /nix/store/6rkgcwb98qy9ik9yvxa0kf0zzz9fj9dv-linux-pam-1.7.1/lib/security/pam_env.so conffile=/etc/pam/environment readenv=0 # env (order 10100)
session required /nix/store/6rkgcwb98qy9ik9yvxa0kf0zzz9fj9dv-linux-pam-1.7.1/lib/security/pam_unix.so # unix (order 10200)
file systemd-user
# Account management.
account required /nix/store/6rkgcwb98qy9ik9yvxa0kf0zzz9fj9dv-linux-pam-1.7.1/lib/security/pam_unix.so # unix (order 11000)

# Authentication management.
auth sufficient /nix/store/6rkgcwb98qy9ik9yvxa0kf0zzz9fj9dv-linux-pam-1.7.1/lib/security/pam_unix.so likeauth try_first_pass # unix (order 11700)
auth required /nix/store/6rkgcwb98qy9ik9yvxa0kf0zzz9fj9dv-linux-pam-1.7.1/lib/security/pam_deny.so # deny (order 12500)

# Password management.
password sufficient /nix/store/6rkgcwb98qy9ik9yvxa0kf0zzz9fj9dv-linux-pam-1.7.1/lib/security/pam_unix.so nullok yescrypt # unix (order 10200)

# Session management.
session required /nix/store/6rkgcwb98qy9ik9yvxa0kf0zzz9fj9dv-linux-pam-1.7.1/lib/security/pam_env.so conffile=/etc/pam/environment readenv=0 # env (order 10100)
session required /nix/store/6rkgcwb98qy9ik9yvxa0kf0zzz9fj9dv-linux-pam-1.7.1/lib/security/pam_unix.so # unix (order 10200)
session optional /nix/store/6rkgcwb98qy9ik9yvxa0kf0zzz9fj9dv-linux-pam-1.7.1/lib/security/pam_loginuid.so # loginuid (order 10300)
session optional /nix/store/a8avqfxd649rfgfpqldja6v38ljb8fj5-systemd-260.1/lib/security/pam_systemd.so # systemd (order 12000)
file useradd
# Account management.
account required /nix/store/6rkgcwb98qy9ik9yvxa0kf0zzz9fj9dv-linux-pam-1.7.1/lib/security/pam_unix.so # unix (order 11000)

# Authentication management.
auth sufficient /nix/store/6rkgcwb98qy9ik9yvxa0kf0zzz9fj9dv-linux-pam-1.7.1/lib/security/pam_rootok.so # rootok (order 10200)
auth sufficient /nix/store/6rkgcwb98qy9ik9yvxa0kf0zzz9fj9dv-linux-pam-1.7.1/lib/security/pam_unix.so likeauth try_first_pass # unix (order 11700)
auth required /nix/store/6rkgcwb98qy9ik9yvxa0kf0zzz9fj9dv-linux-pam-1.7.1/lib/security/pam_deny.so # deny (order 12500)

# Password management.
password sufficient /nix/store/6rkgcwb98qy9ik9yvxa0kf0zzz9fj9dv-linux-pam-1.7.1/lib/security/pam_unix.so nullok yescrypt # unix (order 10200)

# Session management.
session required /nix/store/6rkgcwb98qy9ik9yvxa0kf0zzz9fj9dv-linux-pam-1.7.1/lib/security/pam_env.so conffile=/etc/pam/environment readenv=0 # env (order 10100)
session required /nix/store/6rkgcwb98qy9ik9yvxa0kf0zzz9fj9dv-linux-pam-1.7.1/lib/security/pam_unix.so # unix (order 10200)
file userdel
# Account management.
account required /nix/store/6rkgcwb98qy9ik9yvxa0kf0zzz9fj9dv-linux-pam-1.7.1/lib/security/pam_unix.so # unix (order 11000)

# Authentication management.
auth sufficient /nix/store/6rkgcwb98qy9ik9yvxa0kf0zzz9fj9dv-linux-pam-1.7.1/lib/security/pam_rootok.so # rootok (order 10200)
auth sufficient /nix/store/6rkgcwb98qy9ik9yvxa0kf0zzz9fj9dv-linux-pam-1.7.1/lib/security/pam_unix.so likeauth try_first_pass # unix (order 11700)
auth required /nix/store/6rkgcwb98qy9ik9yvxa0kf0zzz9fj9dv-linux-pam-1.7.1/lib/security/pam_deny.so # deny (order 12500)

# Password management.
password sufficient /nix/store/6rkgcwb98qy9ik9yvxa0kf0zzz9fj9dv-linux-pam-1.7.1/lib/security/pam_unix.so nullok yescrypt # unix (order 10200)

# Session management.
session required /nix/store/6rkgcwb98qy9ik9yvxa0kf0zzz9fj9dv-linux-pam-1.7.1/lib/security/pam_env.so conffile=/etc/pam/environment readenv=0 # env (order 10100)
session required /nix/store/6rkgcwb98qy9ik9yvxa0kf0zzz9fj9dv-linux-pam-1.7.1/lib/security/pam_unix.so # unix (order 10200)
file usermod
# Account management.
account required /nix/store/6rkgcwb98qy9ik9yvxa0kf0zzz9fj9dv-linux-pam-1.7.1/lib/security/pam_unix.so # unix (order 11000)

# Authentication management.
auth sufficient /nix/store/6rkgcwb98qy9ik9yvxa0kf0zzz9fj9dv-linux-pam-1.7.1/lib/security/pam_rootok.so # rootok (order 10200)
auth sufficient /nix/store/6rkgcwb98qy9ik9yvxa0kf0zzz9fj9dv-linux-pam-1.7.1/lib/security/pam_unix.so likeauth try_first_pass # unix (order 11700)
auth required /nix/store/6rkgcwb98qy9ik9yvxa0kf0zzz9fj9dv-linux-pam-1.7.1/lib/security/pam_deny.so # deny (order 12500)

# Password management.
password sufficient /nix/store/6rkgcwb98qy9ik9yvxa0kf0zzz9fj9dv-linux-pam-1.7.1/lib/security/pam_unix.so nullok yescrypt # unix (order 10200)

# Session management.
session required /nix/store/6rkgcwb98qy9ik9yvxa0kf0zzz9fj9dv-linux-pam-1.7.1/lib/security/pam_env.so conffile=/etc/pam/environment readenv=0 # env (order 10100)
session required /nix/store/6rkgcwb98qy9ik9yvxa0kf0zzz9fj9dv-linux-pam-1.7.1/lib/security/pam_unix.so # unix (order 10200)
file vlock
# Account management.
account required /nix/store/6rkgcwb98qy9ik9yvxa0kf0zzz9fj9dv-linux-pam-1.7.1/lib/security/pam_unix.so # unix (order 11000)

# Authentication management.
auth sufficient /nix/store/6rkgcwb98qy9ik9yvxa0kf0zzz9fj9dv-linux-pam-1.7.1/lib/security/pam_unix.so likeauth try_first_pass # unix (order 11700)
auth required /nix/store/6rkgcwb98qy9ik9yvxa0kf0zzz9fj9dv-linux-pam-1.7.1/lib/security/pam_deny.so # deny (order 12500)

# Password management.
password sufficient /nix/store/6rkgcwb98qy9ik9yvxa0kf0zzz9fj9dv-linux-pam-1.7.1/lib/security/pam_unix.so nullok yescrypt # unix (order 10200)

# Session management.
session required /nix/store/6rkgcwb98qy9ik9yvxa0kf0zzz9fj9dv-linux-pam-1.7.1/lib/security/pam_env.so conffile=/etc/pam/environment readenv=0 # env (order 10100)
session required /nix/store/6rkgcwb98qy9ik9yvxa0kf0zzz9fj9dv-linux-pam-1.7.1/lib/security/pam_unix.so # unix (order 10200)
```
`/etc/fstab` is also empty, so this feels like a problem with /etc in general

I think the only reason I am able to log in is because i'm using tailscale ssh, which doesn't use pam.
