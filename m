From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tcp-brutal: init at 1.0.3
Date: Sun, 23 Nov 2025 19:28:25 +0000
Message-ID: <464303.rc2554275904@nixpkgs.nixlore.dev>
In-Reply-To: <464303.patch.46d5d9cd7805@nixpkgs.nixlore.dev>
References: <464303@nixpkgs.nixlore.dev> <464303.patch.46d5d9cd7805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464303#discussion_r2554275904
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tcp-brutal/default.nix b/pkgs/os-specific/linux/tcp-brutal/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  makeFlags = [
> +    "KERNEL_RELEASE=${kernel.modDirVersion}"
> +    "KERNEL_DIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
> +  ];
> +
> +  installPhase = ''
> +    install brutal.ko -Dm444 -t ${placeholder "out"}/lib/modules/${kernel.modDirVersion}/kernel/net/brutal

```suggestion
    install brutal.ko -Dm444 -t $out/lib/modules/${kernel.modDirVersion}/kernel/net/brutal
```
