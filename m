From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python3Packages.pytest: don't wrap binaries"
Date: Thu, 16 Oct 2025 01:32:52 +0000
Message-ID: <451506.c3408850574@nixpkgs.nixlore.dev>
In-Reply-To: <451506@nixpkgs.nixlore.dev>
References: <451506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451506#issuecomment-3408850574
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lf- I was able to reproduce the failure using your test script, thanks! I was also able to make it pass with this change:
```diff
diff -u test.nix.orig test.nix
--- test.nix.orig	2025-10-15 20:55:31
+++ test.nix	2025-10-15 20:56:06
@@ -6,7 +6,7 @@
   ]);
 in
   pkgs.runCommand "test-pytest" {
-    nativeBuildInputs = [ env ];
+    nativeBuildInputs = [ pkgs.python3Packages.pytest env ];
   } ''
     cat > test_foo.py <<EOF
     import pytest
```
Let me know if this satisfies Lix dev shell.
