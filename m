From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] absolute: init at 0.3
Date: Thu, 16 Jul 2026 17:04:56 +0000
Message-ID: <542649.patch.d826c9399ceb@nixpkgs.nixlore.dev>
In-Reply-To: <542649@nixpkgs.nixlore.dev>
References: <542649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542649/commits/d826c9399cebd315061e43bdc8f65b508b0b216e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8e340636622809bc81a0e0725e13568f7f836a0d)
---
 pkgs/by-name/ab/absolute/package.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)
 create mode 100644 pkgs/by-name/ab/absolute/package.nix

diff --git a/pkgs/by-name/ab/absolute/package.nix b/pkgs/by-name/ab/absolute/package.nix
new file mode 100644
index 000000000000..b1f3a53cb152
--- /dev/null
+++ b/pkgs/by-name/ab/absolute/package.nix
@@ -0,0 +1,18 @@
+{ lib, ocamlPackages }:
+
+let
+  inherit (ocamlPackages) buildDunePackage libabsolute;
+in
+
+buildDunePackage {
+  pname = "absolute";
+  inherit (libabsolute) src version;
+
+  __structuredAttrs = true;
+
+  buildInputs = [ libabsolute ];
+
+  meta = libabsolute.meta // {
+    description = "A constraint solver based on abstract domains from the theory of abstract interpretation";
+  };
+}
