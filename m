From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] jetbrains.*: expose libdbm, general cleanups
Date: Thu, 03 Sep 2026 15:15:09 +0000
Message-ID: <553326.rc3925936827@nixpkgs.nixlore.dev>
In-Reply-To: <553326.patch.d31d4cc946cc@nixpkgs.nixlore.dev>
References: <553326@nixpkgs.nixlore.dev> <553326.patch.d31d4cc946cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553326#discussion_r3925936827
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jetbrains-libdbm/libdbusmenu.nix b/pkgs/by-name/je/jetbrains-libdbm/libdbusmenu.nix
> @@ -0,0 +1,96 @@
> [...]
> +  ];
> +
> +  patches = [
> +    ./requires-glib.patch
> +  ];
> +
> +  postPatch = ''
> +    for f in {configure,ltmain.sh,m4/libtool.m4}; do

Nit: I don't think we need a glob here; we can directly pass `for` the strings to iterate over

```suggestion
    for f in configure ltmain.sh m4/libtool.m4; do
```
