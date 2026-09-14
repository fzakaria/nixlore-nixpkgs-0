From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] julia_113{,-bin}: init at 1.13.1
Date: Mon, 14 Sep 2026 07:08:01 +0000
Message-ID: <561865.rc4002894189@nixpkgs.nixlore.dev>
In-Reply-To: <561865.rc3984495993@nixpkgs.nixlore.dev>
References: <561865@nixpkgs.nixlore.dev> <561865.rc3984495993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561865#discussion_r4002894189
X-GitHub-Login: taranarmo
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

It seems to be fixed, quote:

> Good catch, thanks! Upstream omitted the libssh2-CVE-2026-7598-256d04b60d80bf1190e96b0ad1e91b2174d744b1.patch
> file when cutting the 1.13 release. I've restored the missing patch file and kept the full patch chain intact,
> only updating the source paths in deps/libssh2.mk.
