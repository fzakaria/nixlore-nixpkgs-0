From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: fix invalid pointer conversion errors on Clang 23
Date: Tue, 01 Dec 2026 02:32:24 +0000
Message-ID: <592795.rc4748448897@nixpkgs.nixlore.dev>
In-Reply-To: <592795.rc4734192427@nixpkgs.nixlore.dev>
References: <592795@nixpkgs.nixlore.dev> <592795.rc4734192427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592795#discussion_r4748448897
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/util-linux/fdisk-use-the-correct-format-specifiers-for-integer-types.patch b/pkgs/by-name/ut/util-linux/fdisk-use-the-correct-format-specifiers-for-integer-types.patch
> @@ -0,0 +1,242 @@
> [...]
> ++ 	}
> ++
> ++ done:
> ++-	DBG_OBJ(SCRIPT, dp, ul_debug("  size parse result: rc=%d, move=%s, size=%ju, default=%s",
> +++	DBG_OBJ(SCRIPT, dp, ul_debug("  size parse result: rc=%d, move=%s, size=%"PRIu64", default=%s",
> ++ 				rc, pa->resize == FDISK_RESIZE_REDUCE ? "reduce" :
> ++ 				    pa->resize == FDISK_RESIZE_ENLARGE ? "enlarge" : "none",
> ++ 				    pa->size,

Thanks for the catch. I updated the patch.
