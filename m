From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/virtualisation/podman: fix account-utils edge-case
Date: Thu, 10 Dec 2026 18:31:03 +0000
Message-ID: <591360.c7596310692@nixpkgs.nixlore.dev>
In-Reply-To: <591360@nixpkgs.nixlore.dev>
References: <591360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591360#issuecomment-7596310692
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Why does commit [391d9e3](https://github.com/NixOS/nixpkgs/commit/391d9e33663c83584a50a3db7c7f773ce747549e) say "Start VMs in parallel"? Is there something missing from this commit?
> 
> No, this code from before the commit caused all VMs to start sequentially:
> 
> ```python
>     rootful.wait_for_unit("sockets.target")
>     rootful_runc.wait_for_unit("sockets.target")
>     rootless.wait_for_unit("sockets.target")
>     docker.wait_for_unit("sockets.target")
>     docker_compat.wait_for_unit("sockets.target")
> ```
> 
> `start_all()` was doing nothing before, but now starts the VMs in parallel

I'm pretty sure `start_all()` is the thing that starts the VMs (see `nixos/lib/test-driver/src/test_driver/driver.py`). `wait_for_unit` just does what it says (see `nixos/lib/test-driver/src/test_driver/machine/__init__.py`).
