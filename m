From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] Qubes packages (Its alive!)
Date: Thu, 07 Nov 2024 22:13:20 +0000
Message-ID: <341215.rc1833439778@nixpkgs.nixlore.dev>
In-Reply-To: <341215.rc1779735684@nixpkgs.nixlore.dev>
References: <341215@nixpkgs.nixlore.dev> <341215.rc1779735684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341215#discussion_r1833439778
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/qubes-gui-daemon/0001-fix-make-shmoverride-initfirst.patch b/pkgs/by-name/qu/qubes-gui-daemon/0001-fix-make-shmoverride-initfirst.patch
> @@ -0,0 +1,25 @@
> [...]
> +--- a/shmoverride/Makefile
> ++++ b/shmoverride/Makefile
> +@@ -37,7 +37,7 @@ all: shmoverride.so X-wrapper-qubes
> +
> + shmoverride.so: shmoverride.o ./list.o
> + 	$(CC) $(CFLAGS) $(extra_cflags) -shared -o shmoverride.so \
> +-		shmoverride.o list.o -ldl -lxenctrl -lxengnttab -Wl,-Bsymbolic
> ++		shmoverride.o list.o -ldl -lxenctrl -lxengnttab -Wl,-Bsymbolic -Wl,-z,initfirst

A temporary fix is merged upstream.
