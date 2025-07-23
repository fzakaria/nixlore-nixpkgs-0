From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tup: fuse readirplus patch
Date: Wed, 23 Jul 2025 12:45:05 +0000
Message-ID: <427602.rc2225482505@nixpkgs.nixlore.dev>
In-Reply-To: <427602.patch.93fe7025b4f3@nixpkgs.nixlore.dev>
References: <427602@nixpkgs.nixlore.dev> <427602.patch.93fe7025b4f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427602#discussion_r2225482505
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tup/fix_newer_fuse3_file_reads.patch b/pkgs/by-name/tu/tup/fix_newer_fuse3_file_reads.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/src/tup/server/fuse_fs.c
> ++++ b/src/tup/server/fuse_fs.c
> +@@ -1480,7 +1480,7 @@ static void *tup_fs_init(struct fuse_conn_info *conn, struct fuse_config *cfg)
> + static void *tup_fs_init(struct fuse_conn_info *conn)
> + #endif
> + {
> +-	(void) conn;
> ++	conn->want = conn->want & ~FUSE_CAP_READDIRPLUS;

put this in `#ifdef FUSE3` and original one in else
