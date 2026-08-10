From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: fix
Date: Mon, 10 Aug 2026 13:38:37 +0000
Message-ID: <548582.rc3749991703@nixpkgs.nixlore.dev>
In-Reply-To: <548582.rc3748278943@nixpkgs.nixlore.dev>
References: <548582@nixpkgs.nixlore.dev> <548582.rc3748278943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548582#discussion_r3749991703
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceph/python-common.nix b/pkgs/by-name/ce/ceph/python-common.nix
> @@ -21,6 +31,8 @@ ceph-python.pkgs.buildPythonPackage {
>      pyyaml
>    ];
>  
> +  pythonImportsCheck = [ "ceph" ];

Yes, by default, no module is checked for. They need to be explicitly listed (independently of what `pname` is).
