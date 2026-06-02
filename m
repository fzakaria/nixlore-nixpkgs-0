From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Tue, 02 Jun 2026 19:04:19 +0000
Message-ID: <461881.rc3343737241@nixpkgs.nixlore.dev>
In-Reply-To: <461881.patch.197a42f8253f@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev> <461881.patch.197a42f8253f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#discussion_r3343737241
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polymc/package.nix b/pkgs/by-name/po/polymc/package.nix
> @@ -0,0 +1,146 @@
> [...]
> +  jdk17,
> +  jdk8,
> +
> +  additionalLibraries ? [ ],
> +  additionalBinaries ? [ ],
> +
> +  polymc-unwrapped,
> +  kdePackages,

IIRC, we're supposed to use `qt6` or `qt5` rather than `kdePackages`, unless this is actually a KDE-distributed package.


```suggestion
  qt6,
```

You can then use `qt6.wrapQtAppsHook` (etc).
