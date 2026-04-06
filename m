From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Mon, 06 Apr 2026 15:52:08 +0000
Message-ID: <494583.rc3040312489@nixpkgs.nixlore.dev>
In-Reply-To: <494583.patch.b3f38f8397bb@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev> <494583.patch.b3f38f8397bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#discussion_r3040312489
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceph/python-common.nix b/pkgs/by-name/ce/ceph/python-common.nix
> @@ -0,0 +1,29 @@
> [...]
> +  inherit (ceph-src) version;
> +  src = ceph-src;
> +
> +  sourceRoot = "${ceph-src.name}/src/python-common";
> +
> +  propagatedBuildInputs = with ceph-python.pkgs; [
> +    pyyaml
> +  ];

```suggestion

  build-system = with ceph-python.pkgs; [
    setuptools
  ];

  dependencies = with ceph-python.pkgs; [
    pyyaml
  ];
```
