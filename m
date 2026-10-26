From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: disable filesystem tests that fail on ZFS systems
Date: Mon, 26 Oct 2026 07:22:49 +0000
Message-ID: <565182.c6410523815@nixpkgs.nixlore.dev>
In-Reply-To: <565182@nixpkgs.nixlore.dev>
References: <565182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565182#issuecomment-6410523815
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's my attempt at doing the due diligence background work necessary to land this patch as per @me-and's checklist.

I was able to reproduce the t0050-filesystem failures on a debootstrap chroot running out of a zfs mount. I was _not_ able to reproduce the t7527-builtin-fsmonitor failures in the same environment, no matter how hard I tried to replicate the nix build sandbox conditions. To be clear, that test does in fact fail for me when I try to do a world-rebuild on this system, but I couldn't figure out what the exact reason for this is. My only hint is that it's specifically assertion 66 of t7527 that's failing, which is the `Unicode nfc/nfd` test. Specifically, outside the sandbox the test is actually autodetected as skipped because the precondition `!UNICODE_COMPOSITION_SENSITIVE` was not met, so it gets skipped. I tried all sorts of weird combinations of bind and overlay mounts and out-of-tree tests to see what the deal was, but I could not trip it. This doesn't make any sense to me.

Furthermore, I was able to narrow the scope of the disabled tests quite substancially. My current diff against nixpkgs master which causes this build to succeed is as follows. I don't care about attribution; if you can get it in faster by copying it from here go ahead. I release this code into the public domain.

```diff
diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
index e4404ea00bb3..a09522da0395 100644
--- a/pkgs/by-name/gi/git/package.nix
+++ b/pkgs/by-name/gi/git/package.nix
@@ -536,7 +536,7 @@ stdenv.mkDerivation (finalAttrs: {
         mv t/{,skip-}$test.sh || true
       else
         sed -i t/$test.sh \
-          -e "/^\s*test_expect_.*$pattern/,/^\s*' *\$/{s/^/: #/}"
+          -e "/^.*$pattern/,/^\s*' *\$/{s/^/: #/}"
       fi
     }
 
@@ -584,8 +584,10 @@ stdenv.mkDerivation (finalAttrs: {
     disable_test t1517-outside-repo
 
     # Fails reproducibly on ZFS on Linux with formD normalization
-    disable_test t0021-conversion
+    disable_test t0021-conversion 'mode_prereq '
+    disable_test t0050-filesystem 'unicode normalization'
     disable_test t3910-mac-os-precompose
+    disable_test t7527-builtin-fsmonitor 'Unicode nfc.nfd'
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
     # XXX: Some tests added in 2.24.0 fail.
```

The regex needs to be altered because one of these tests is parametrized based on something else so the line is `$test_unicode whatever` instead of `test_expect_xxx whatever`.

As an aside, I need to rebuild the world because #577654 hasn't hit master yet and I need it to rebuild a cross system in order to get the php2shell patches, and furthermore I only have zfs build machines. I realize this is a stupid situation I've gotten myself into, but I think it would be valuable to have these patches in to service this kind of case.
