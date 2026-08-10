From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: fix
Date: Mon, 10 Aug 2026 11:26:30 +0000
Message-ID: <548582.rc3749031778@nixpkgs.nixlore.dev>
In-Reply-To: <548582.rc3748278943@nixpkgs.nixlore.dev>
References: <548582@nixpkgs.nixlore.dev> <548582.rc3748278943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548582#discussion_r3749031778
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceph/python-common.nix b/pkgs/by-name/ce/ceph/python-common.nix
> @@ -21,6 +31,8 @@ ceph-python.pkgs.buildPythonPackage {
>      pyyaml
>    ];
>  
> +  pythonImportsCheck = [ "ceph" ];

As far I as I checked, `pythonImportsCheck` only runs when you explicitly declare it, completely independent of `pname`. Checking that imports work is an optional feature.

https://github.com/NixOS/nixpkgs/blob/0ff5f8a91af6af3d238ec988ebea333df966a1ad/pkgs/development/interpreters/python/hooks/python-imports-check-hook.sh#L6-L10
