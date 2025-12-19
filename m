From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.libxc: init at 7.0.0
Date: Fri, 19 Dec 2025 13:53:20 +0000
Message-ID: <471599.rc2635173805@nixpkgs.nixlore.dev>
In-Reply-To: <471599.patch.ed9857820a18@nixpkgs.nixlore.dev>
References: <471599@nixpkgs.nixlore.dev> <471599.patch.ed9857820a18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471599#discussion_r2635173805
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libxc/python.nix b/pkgs/by-name/li/libxc/python.nix
> @@ -0,0 +1,37 @@
> [...]
> +    nativeBuildInputs
> +    ;
> +
> +  pyproject = true;
> +
> +  preConfigure = ''
> +    export CMAKE_POLICY_VERSION_MINIMUM=3.5
> +  '';

```suggestion
  cmakeFlags = [
    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
  ];
```
(to be consistent with libxc itself).
or even better: pull in the upstream patch https://gitlab.com/libxc/libxc/-/commit/450202adb8a3d698841dca853f2999b1befd932e into libxc itself and then just inherit the patches from libxc.
