From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: Use pytest assertion rewriting
Date: Sun, 28 Dec 2025 13:25:54 +0000
Message-ID: <474613.c3694746092@nixpkgs.nixlore.dev>
In-Reply-To: <474613@nixpkgs.nixlore.dev>
References: <474613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474613#issuecomment-3694746092
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This only gives the most basic information though, no?

While it doesn't show `locals()` and `globals()` like it pytest, it does destructure the (possibly nested) arguments.

For example applying the following diff:
```diff
diff --git a/nixos/tests/brscan5.nix b/nixos/tests/brscan5.nix
index 419518859891..a328bc495c82 100644
--- a/nixos/tests/brscan5.nix
+++ b/nixos/tests/brscan5.nix
@@ -32,3 +32,3 @@
     regexp = 'openat\(.*libsane-brother5.so.1", O_RDONLY|O_CLOEXEC\) = \d\d*$'
-    assert len([x for x in strace if re.match(regexp,x)]) > 0
+    assert len([x for x in strace if re.match(regexp,x)]) < 0
 
```
... results in:
```
AssertionError: assert 2 < 0
 +  where 2 = len(['openat(AT_FDCWD, "/etc/sane-libs/libsane-brother5.so.1", O_RDONLY) = 11', 'openat(AT_FDCWD, "/etc/sane-libs/libsane-brother5.so.1", O_RDONLY|O_CLOEXEC) = 11'])
```
> I tried this a while ago and wasn't satisfied with the result (and having results comparable to the quality of pytest seemed to be far more complicated), so I went for a different route and nowadays, we have `t.assertEqual()` et al. in the test driver.

`assertEqual` however doesn't give you nested information eg. if the result is from a function call.
