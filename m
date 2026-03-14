From: "dadada" <dadada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services/misc/soft-serve: service does not have permissions to execute hooks
Date: Sat, 14 Mar 2026 20:42:29 +0000
Message-ID: <498748.c4061349630@nixpkgs.nixlore.dev>
In-Reply-To: <498748@nixpkgs.nixlore.dev>
References: <498748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498748#issuecomment-4061349630
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be an effect of `DynamicUser`?

In the namespace of the unit:

```
$ mount  | grep var
tmpfs on /var/lib/private type tmpfs (ro,nosuid,nodev,noexec,size=4096k,nr_inodes=1024,mode=755)
/dev/vda on /var/lib/private/soft-serve type ext4 (rw,nosuid,nodev,noexec,relatime,idmapped)
tmpfs on /var/tmp type tmpfs (rw,nosuid,nodev,size=98748k,nr_inodes=409600,mode=700)
```

Notice the noexec mount option.
