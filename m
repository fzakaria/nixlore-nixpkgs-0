From: "Samuel Silva" <samuel@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] renode-bin: fix build with python 3.14
Date: Wed, 18 Nov 2026 16:31:28 +0000
Message-ID: <589986.patch.376549abb94a@nixpkgs.nixlore.dev>
In-Reply-To: <589986@nixpkgs.nixlore.dev>
References: <589986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589986/commits/376549abb94aebb42cbac048cecab69c5b512355
X-GitHub-Login: znaniye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
---
 pkgs/by-name/re/renode-bin/package.nix        |  2 ++
 .../robotframework-python3.14-isatty.patch    | 23 +++++++++++++++++++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/re/renode-bin/robotframework-python3.14-isatty.patch

diff --git a/pkgs/by-name/re/renode-bin/package.nix b/pkgs/by-name/re/renode-bin/package.nix
index 8092dcd89025..30ed8b93c85e 100644
--- a/pkgs/by-name/re/renode-bin/package.nix
+++ b/pkgs/by-name/re/renode-bin/package.nix
@@ -59,6 +59,8 @@ let
           })
           # typing.Union is types.UnionType since Python 3.14
           ./robotframework-python3.14-type-name.patch
+          # Fix `isatty` with detached buffers on Python 3.14+
+          ./robotframework-python3.14-isatty.patch
         ];
       }))
     ];
diff --git a/pkgs/by-name/re/renode-bin/robotframework-python3.14-isatty.patch b/pkgs/by-name/re/renode-bin/robotframework-python3.14-isatty.patch
new file mode 100644
index 000000000000..0c334a8c314c
--- /dev/null
+++ b/pkgs/by-name/re/renode-bin/robotframework-python3.14-isatty.patch
@@ -0,0 +1,23 @@
+Backport of https://github.com/robotframework/robotframework/commit/ca249542582f
+("Fix `isatty` utility with detached buffers") to robotframework 6.1.
+
+Since Python 3.14, accessing `buffer` on a detached TextIOWrapper raises
+ValueError instead of returning None.
+
+--- a/src/robot/utils/misc.py
++++ b/src/robot/utils/misc.py
+@@ -114,13 +114,10 @@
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
