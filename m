From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] classicube: 1.3.7 -> 1.3.8
Date: Fri, 06 Mar 2026 20:37:06 +0000
Message-ID: <491622.rc2897746199@nixpkgs.nixlore.dev>
In-Reply-To: <491622.patch.787689860ba7@nixpkgs.nixlore.dev>
References: <491622@nixpkgs.nixlore.dev> <491622.patch.787689860ba7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491622#discussion_r2897746199
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/classicube/fix-linking.patch b/pkgs/by-name/cl/classicube/fix-linking.patch
> @@ -1,14 +1,14 @@
> [...]
> - 	CFLAGS  += -DCC_BUILD_ICON
> --	LIBS    =  -lX11 -lXi -lpthread -lGL -ldl
> -+	LIBS    =  -lX11 -lXi -lpthread -lGL -ldl -lcurl -lopenal
> - 	BUILD_DIR = build-linux
> - endif
> + 	# -lm may be needed for __builtin_sqrtf (in cases where it isn't replaced by a CPU instruction intrinsic)
> +-	LIBS    =  -lX11 -lXi -lpthread -lGL -ldl -lm
> ++	LIBS    =  -lX11 -lXi -lpthread -lGL -ldl -lm -lcurl -lopenal

Non-blocking: we could use `substituteInPlace` instead of vendoring this one-line patch.
