From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] julia_113{,-bin}: init at 1.13.1
Date: Thu, 10 Sep 2026 23:44:15 +0000
Message-ID: <561865.rc3984495993@nixpkgs.nixlore.dev>
In-Reply-To: <561865.r5173372858@nixpkgs.nixlore.dev>
References: <561865@nixpkgs.nixlore.dev> <561865.r5173372858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561865#discussion_r3984495993
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/patches/1.13/0001-libssh2-fix-source-build.patch b/pkgs/development/compilers/julia/patches/1.13/0001-libssh2-fix-source-build.patch
> @@ -0,0 +1,62 @@
> [...]
> +
> +--- a/deps/libssh2.mk
> ++++ b/deps/libssh2.mk
> +@@ -32,45 +32,40 @@
> +
> + LIBSSH2_SRC_PATH := $(SRCCACHE)/$(LIBSSH2_SRC_DIR)
> +
> +-$(SRCCACHE)/libssh2-$(LIBSSH2_VER)/libssh2-CVE-2026-7598-256d04b60d80bf1190e96b0ad1e91b2174d744b1.patch-applied: $(SRCCACHE)/libssh2-$(LIBSSH2_VER)/source-extracted

[P1] The libssh2 patch removes a security fix. Lines 13–19 (/tmp/nixpkgs-review-561865/pkgs/development/compilers/julia/patches/1.13/0001-libssh2-fix-source-build.patch:13) delete CVE-2026-7598 from the patch chain. Julia still bundles libssh2 1.11.1, and none of the remaining patches modifies the affected userauth.c. I verified that the omitted upstream fix (https://github.com/libssh2/libssh2/commit/256d04b60d80bf1190e96b0ad1e91b2174d744b1) still applies afterward. Correcting the source paths is reasonable; removing this fix is not.
