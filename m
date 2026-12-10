From: =?utf-8?q?Fran=C3=A7ois_Chaix?= <fr.chaix+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mypaint: fix startup with PyGObject >= 3.51
Date: Thu, 10 Dec 2026 12:01:18 +0000
Message-ID: <600311.patch.fc2abc6ee545@nixpkgs.nixlore.dev>
In-Reply-To: <600311@nixpkgs.nixlore.dev>
References: <600311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600311/commits/fc2abc6ee5458254abada72069b7429069156191
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PyGObject 3.51 turned enums without a registered GType into stdlib enums,
which replaced the `value_name` attribute with `name`. mypaint 2.0.1 still
uses the former, so it aborts on its way to the main window:

    AttributeError: 'UserDirectory' object has no attribute 'value_name'

The upstream commits fixing this (7e4ec24 and 1a7c622) are only present in
the still-open backport PR mypaint/mypaint#1252, and cannot be applied to
the 2.0.1 tarball, where the affected lines are formatted differently.

Ref: https://github.com/NixOS/nixpkgs/issues/447234

Assisted-by: pi 0.86.0, model deepseek-flash (DeepSeek V4.1 Flash)
(cherry picked from commit 2a756cb3819618f46327ef3913eeb65d759cc9c1)
---
 pkgs/by-name/my/mypaint/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/my/mypaint/package.nix b/pkgs/by-name/my/mypaint/package.nix
index c8694de75e96..59aa45b1bf1d 100644
--- a/pkgs/by-name/my/mypaint/package.nix
+++ b/pkgs/by-name/my/mypaint/package.nix
@@ -97,6 +97,17 @@ buildPythonApplication (finalAttrs: {
     })
   ];
 
+  # PyGObject >= 3.51 turns enums without a registered GType into stdlib enums,
+  # which dropped the `value_name` attribute in favour of `name`.
+  # Upstream commits 7e4ec24 and 1a7c622 only live in the still-open backport
+  # PR mypaint/mypaint#1252, and do not apply to the 2.0.1 tarball, where the
+  # affected lines are formatted differently.
+  # https://github.com/NixOS/nixpkgs/issues/447234
+  postPatch = ''
+    substituteInPlace lib/glib.py gui/device.py gui/inputtestwindow.py \
+      --replace-fail .value_name .name
+  '';
+
   nativeBuildInputs = [
     gettext
     pkg-config
