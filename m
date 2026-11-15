From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbpf: 1.7.0 -> 1.8.0
Date: Sun, 15 Nov 2026 01:03:54 +0000
Message-ID: <570639.c6887029549@nixpkgs.nixlore.dev>
In-Reply-To: <570639@nixpkgs.nixlore.dev>
References: <570639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570639#issuecomment-6887029549
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I can save you time here it's probably [87896082a7a05c1180d9ecb105f71923202849a6](https://github.com/libbpf/libbpf/commit/87896082a7a05c1180d9ecb105f71923202849a6)

but I don't get the error, hdr_len = 32 is fine and should be > offsetofend(struct btf_header, str_len) (which should be 24)

Could you test with this patch to ensure offsetofend is correct?
```
diff --git a/src/btf.c b/src/btf.c
index d2ff6f5d6d5b..764156a6445f 100644
--- a/src/btf.c
+++ b/src/btf.c
@@ -302,8 +302,8 @@ static int btf_parse_hdr(struct btf *btf)
 		btf->swapped_endian = true;
 		hdr_len = bswap_32(hdr->hdr_len);
 		if (hdr_len < offsetofend(struct btf_header, str_len)) {
-			pr_warn("Can't load BTF with non-native endianness due to unsupported header length %u\n",
-				hdr_len);
+			pr_warn("Can't load BTF with non-native endianness due to unsupported header length %u < %zu\n",
+				hdr_len, offsetofend(struct btf_header, str_len));
 			return -ENOTSUP;
 		}
 	} else if (hdr->magic != BTF_MAGIC) {
```
