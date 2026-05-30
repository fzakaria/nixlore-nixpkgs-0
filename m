From: "ysnt-yes" <ysnt-yes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] truenas-incus-ctl: init at 0.7.7
Date: Sat, 30 May 2026 22:55:13 +0000
Message-ID: <522004.c4585082005@nixpkgs.nixlore.dev>
In-Reply-To: <522004@nixpkgs.nixlore.dev>
References: <522004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522004#issuecomment-4585082005
X-GitHub-Login: ysnt-yes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ysnt-yes Thanks for adding this. May I ask how you are currently using incus with th truenas storage backend? For me this still does not work because incus is missing the path entry to `truenas-incus-ctl` and other packages like `openiscsi`

```nix
# Unstable
environment.systemPackages = [ pkgs.truenas_incus_ctl pkgs.openiscsi ];
systemd.services.incus.path = [ pkgs.truenas_incus_ctl pkgs.openiscsi pkgs.squashfsTools ];
# you also need to install openiscsi and give it a name
```
