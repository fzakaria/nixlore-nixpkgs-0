From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] renode-bin: fix robotframework 6.1 build with current Python
Date: Thu, 26 Nov 2026 11:20:58 +0000
Message-ID: <593577.patch.7d064f30ef7e@nixpkgs.nixlore.dev>
In-Reply-To: <593577@nixpkgs.nixlore.dev>
References: <593577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593577/commits/7d064f30ef7e994a282c33a975932a86eb777115
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python now raises ValueError when the code reads the buffer attribute
of a stream whose buffer is detached. The isatty() helper in
robotframework 6.1 reads that attribute before its try block, so the
test_with_detached_io_buffer unit test fails and the override does not
build.

Backport the upstream fix, which removes the attribute check and lets
the existing ValueError handler catch this case.

Upstream: https://github.com/robotframework/robotframework/commit/ca249542582f2b5d69a409e32bc7e11967ff7237
Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/re/renode-bin/package.nix        |  1 +
 ...obotframework-isatty-detached-buffer.patch | 20 +++++++++++++++++++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/by-name/re/renode-bin/robotframework-isatty-detached-buffer.patch

diff --git a/pkgs/by-name/re/renode-bin/package.nix b/pkgs/by-name/re/renode-bin/package.nix
index 8092dcd89025..b64d53eb56f5 100644
--- a/pkgs/by-name/re/renode-bin/package.nix
+++ b/pkgs/by-name/re/renode-bin/package.nix
@@ -59,6 +59,7 @@ let
           })
           # typing.Union is types.UnionType since Python 3.14
           ./robotframework-python3.14-type-name.patch
+          ./robotframework-isatty-detached-buffer.patch
         ];
       }))
     ];
diff --git a/pkgs/by-name/re/renode-bin/robotframework-isatty-detached-buffer.patch b/pkgs/by-name/re/renode-bin/robotframework-isatty-detached-buffer.patch
new file mode 100644
index 000000000000..edcf49479f40
--- /dev/null
+++ b/pkgs/by-name/re/renode-bin/robotframework-isatty-detached-buffer.patch
@@ -0,0 +1,20 @@
+Backport of https://github.com/robotframework/robotframework/commit/ca249542582f2b5d69a409e32bc7e11967ff7237
+
+--- a/src/robot/utils/misc.py
++++ b/src/robot/utils/misc.py
+@@ -114,14 +114,11 @@
+ 
+ 
+ def isatty(stream):
+-    # first check if buffer was detached
+-    if hasattr(stream, 'buffer') and stream.buffer is None:
+-        return False
+     if not hasattr(stream, 'isatty'):
+         return False
+     try:
+         return stream.isatty()
+-    except ValueError:    # Occurs if file is closed.
++    except ValueError:    # Occurs if stream is closed or its buffer is detached.
+         return False
+ 
+ 
