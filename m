From: "Redhawk18" <redhawk76767676@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xvwm: init at 2.2
Date: Thu, 07 May 2026 22:50:27 +0000
Message-ID: <517840.patch.f0844c860152@nixpkgs.nixlore.dev>
In-Reply-To: <517840@nixpkgs.nixlore.dev>
References: <517840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517840/commits/f0844c860152daf9710bd0627ad456246bf17e2a
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sophie <sophimoo@protonmail.com>
---
 pkgs/by-name/xv/xvwm/package.nix | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/xv/xvwm/package.nix

diff --git a/pkgs/by-name/xv/xvwm/package.nix b/pkgs/by-name/xv/xvwm/package.nix
new file mode 100644
index 000000000000..74b9fa7f4fdc
--- /dev/null
+++ b/pkgs/by-name/xv/xvwm/package.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  fetchFromGitea,
+  dwm,
+}:
+
+dwm.overrideAttrs (oldAttrs: {
+  pname = "xvwm";
+  version = "2.2";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "wh1tepearl";
+    repo = "vxwm";
+    rev = "fcd4b314c820030f4883d3ac43434e3bf92ab895";
+    hash = "sha256-NgUMODXr4ijoxS6WVxeMCdhcgzVCFfotq/o1USV3LOQ=";
+  };
+
+  meta = oldAttrs.meta // {
+    homepage = "https://codeberg.org/wh1tepearl/vxwm";
+    description = "Versatile X Window Manager for X11 forked from dwm.";
+    mainProgram = "vxwm";
+    maintainers = with lib.maintainers; [ sophimoo ];
+  };
+})
