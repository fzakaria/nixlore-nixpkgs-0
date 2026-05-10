From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 2.9.0 -> 2.10.3
Date: Sun, 10 May 2026 21:01:41 +0000
Message-ID: <508784.c4416338115@nixpkgs.nixlore.dev>
In-Reply-To: <508784@nixpkgs.nixlore.dev>
References: <508784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508784#issuecomment-4416338115
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of my ZFS pools broke but Netdata did not notify me. Added an extra patch to disable executable path validation for executables located in `/nix/store`. This was introduced in `v2.10.0` netdata/netdata@f6f0b6f137905cdec4d7b79300dc767bc5ece84a.

```
> ./libexec/netdata/plugins.d/go.d.plugin -c /etc/netdata/conf.d -d -m zfspool
...
ERR jobruntime/job_v1.go:247 init failed: zpool exec initialization: directory /nix/store must not be writable by group/others (current permissions: dtrwxrwxr-x / 0775) collector=zfspool job=local config_source="user/file reader"
```
