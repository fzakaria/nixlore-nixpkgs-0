From: "vmfunc" <vmfunc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfsdump: fix buffer overflow crash
Date: Sun, 21 Jun 2026 08:38:17 +0000
Message-ID: <533325.c4761410036@nixpkgs.nixlore.dev>
In-Reply-To: <533325@nixpkgs.nixlore.dev>
References: <533325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533325#issuecomment-4761410036
X-GitHub-Login: vmfunc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

heres the scoped version if u want it. routes the 4 strcpy in dump_dirent through the byte offset the fn already computes instead of the sized `dh_name` lvalue, so fortify cant sub-object-size it and the rest of the pkg keeps hardening it drops the need for `hardeningDisable` entirely.

```diff
--- a/dump/content.c
+++ b/dump/content.c
@@ -5151,14 +5151,14 @@ dump_dirent(drive_t *drivep,
 		dhdrp->dh_sz = (uint16_t)sz;
 		dhdrp->dh_gen = (uint16_t)(gen & DENTGENMASK);
 		if (name) {
-			strcpy(dhdrp->dh_name, name);
+			strcpy((char *)dhdrp + name_offset, name);
 		}
 
 		dhdrp->dh_checksum = calc_checksum(dhdrp, DIRENTHDR_SZ);
 
 		xlate_direnthdr_v1(dhdrp, tmpdhdrp, 1);
 		if (name) {
-			strcpy(tmpdhdrp->dh_name, name);
+			strcpy((char *)tmpdhdrp + name_offset, name);
 		}
 	} else {
 		direnthdr_t *dhdrp = (direnthdr_t *)contextp->cc_mdirentbufp;
@@ -5169,14 +5169,14 @@ dump_dirent(drive_t *drivep,
 		dhdrp->dh_gen = gen;
 		dhdrp->dh_sz = (uint16_t)sz;
 		if (name) {
-			strcpy(dhdrp->dh_name, name);
+			strcpy((char *)dhdrp + name_offset, name);
 		}
 
 		dhdrp->dh_checksum = calc_checksum(dhdrp, DIRENTHDR_SZ);
 
 		xlate_direnthdr(dhdrp, tmpdhdrp, 1);
 		if (name) {
-			strcpy(tmpdhdrp->dh_name, name);
+			strcpy((char *)tmpdhdrp + name_offset, name);
 		}
 	}
 
```

one correction to my own comment above while verifying tho

plain `_FORTIFY_SOURCE` doesnt actually trip this, gcc still treats the trailing `[6]` as flexible. the real trigger is `-fstrict-flex-arrays` (which the stdenv pulls in alongside fortify), then `__strcpy_chk` sub-object-sizes `dh_name` to 6 and SIGABRTs on any name >5 chars. the computed char* defeats it

repro'd on glibc across `_FORTIFY_SOURCE` 2/3 x `-fstrict-flex-arrays` 1/2/3: baseline aborts, patched is clean. and only the strcpy sites trip, restore-side strlen + the 8-into-6 memcpy dont fault under the same flags so they dont need touching i believe

tho would carry as `patches = [ ./... ]` pending upstream

heads up i couldnt full nix-build xfsdump (only have a darwin box on hand atm) so it wants a real linux build check, but the mechanism + fix are verified via the repro.
