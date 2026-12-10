From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/virtualisation/podman: fix account-utils edge-case
Date: Thu, 10 Dec 2026 14:25:47 +0000
Message-ID: <591360.c7589177204@nixpkgs.nixlore.dev>
In-Reply-To: <591360@nixpkgs.nixlore.dev>
References: <591360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591360#issuecomment-7589177204
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why does commit [391d9e3](https://github.com/NixOS/nixpkgs/commit/391d9e33663c83584a50a3db7c7f773ce747549e) say "Start VMs in parallel"? Is there something missing from this commit?

No, this code from before the commit caused all VMs to start sequentially:
```python
    rootful.wait_for_unit("sockets.target")
    rootful_runc.wait_for_unit("sockets.target")
    rootless.wait_for_unit("sockets.target")
    docker.wait_for_unit("sockets.target")
    docker_compat.wait_for_unit("sockets.target")
```

`start_all()` was doing nothing before, but now starts the VMs in parallel
