From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sip: make wheel ordering deterministic
Date: Mon, 19 Oct 2026 03:34:16 +0000
Message-ID: <575831.patch.4b6107e2e7f4@nixpkgs.nixlore.dev>
In-Reply-To: <575831@nixpkgs.nixlore.dev>
References: <575831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575831/commits/4b6107e2e7f4bd095832a8ed65f0fa5967a28577
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sort directory traversal and filenames when assembling wheels so filesystem enumeration does not change the archive.

Assisted-by: pi (OpenAI gpt-6.1-sol)
---
 pkgs/development/python-modules/sip/default.nix      |  2 ++
 .../sip/deterministic-wheel-order.patch              | 12 ++++++++++++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/development/python-modules/sip/deterministic-wheel-order.patch

diff --git a/pkgs/development/python-modules/sip/default.nix b/pkgs/development/python-modules/sip/default.nix
index beedae84943c..d1c02a918276 100644
--- a/pkgs/development/python-modules/sip/default.nix
+++ b/pkgs/development/python-modules/sip/default.nix
@@ -34,6 +34,8 @@ buildPythonPackage (finalAttrs: {
   ];
 
   patches = [
+    ./deterministic-wheel-order.patch
+
     # Backports pyqt5 compile failure fix from upstream
     # https://github.com/Python-SIP/sip/issues/114
     (fetchpatch {
diff --git a/pkgs/development/python-modules/sip/deterministic-wheel-order.patch b/pkgs/development/python-modules/sip/deterministic-wheel-order.patch
new file mode 100644
index 000000000000..73b98ff5f621
--- /dev/null
+++ b/pkgs/development/python-modules/sip/deterministic-wheel-order.patch
@@ -0,0 +1,12 @@
+diff --git a/sipbuild/builder.py b/sipbuild/builder.py
+--- a/sipbuild/builder.py
++++ b/sipbuild/builder.py
+@@ -200,5 +200,6 @@ class Builder(AbstractBuilder):
+         with ZipFile(wheel_path, 'w') as zf:
+-            for dirpath, _, filenames in os.walk('.'):
+-                for filename in filenames:
++            for dirpath, dirnames, filenames in os.walk('.'):
++                dirnames.sort()
++                for filename in sorted(filenames):
+                     # This will result in a name with no leading '.'.
+                     name = os.path.relpath(os.path.join(dirpath, filename))
