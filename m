From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: fix
Date: Sun, 09 Aug 2026 19:26:45 +0000
Message-ID: <548582.rc3744963180@nixpkgs.nixlore.dev>
In-Reply-To: <548582.rc3708026861@nixpkgs.nixlore.dev>
References: <548582@nixpkgs.nixlore.dev> <548582.rc3708026861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548582#discussion_r3744963180
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceph/python-common.nix b/pkgs/by-name/ce/ceph/python-common.nix
> @@ -30,5 +30,8 @@ ceph-python.pkgs.buildPythonPackage {
>      "test_valid_addr"
>    ];
>  
> +  # importlib.metadata.PackageNotFoundError: No package metadata was found for ceph-common

I first intended to ask whether a drawback of that wouldn't be ambiguous build output such as

```
these 12 derivations will be built:
  /nix/store/123...-ceph-20.nix
  /nix/store/456...-ceph-20.nix
```

where you cannot tell the C++ from the Python build easily, and it looks like 2 big Ceph builds, but then I found it is already rendered differently:

```
   /nix/store/yfh9gvgdibkfn8mh09n58q1wyw84vnk8-python3.14-ceph-20.2.2.drv
   /nix/store/byrjibkx2vrh7w1dcqnqjpxxclwl9x1g-ceph-20.2.2.drv
```

so that seems fine.
