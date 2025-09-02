From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] why3find: init at 1.2.0
Date: Tue, 02 Sep 2025 05:46:47 +0000
Message-ID: <439428.patch.81d11d122671@nixpkgs.nixlore.dev>
In-Reply-To: <439428@nixpkgs.nixlore.dev>
References: <439428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439428/commits/81d11d122671bed2b931c9ec8190ee05651bda3c
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/why3find/package.nix | 32 ++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/wh/why3find/package.nix

diff --git a/pkgs/by-name/wh/why3find/package.nix b/pkgs/by-name/wh/why3find/package.nix
new file mode 100644
index 000000000000..95458e0deb5b
--- /dev/null
+++ b/pkgs/by-name/wh/why3find/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchurl,
+  ocamlPackages,
+  why3,
+}:
+
+with ocamlPackages;
+buildDunePackage {
+  pname = "why3find";
+  version = "1.2.0";
+
+  src = fetchurl {
+    url = "https://git.frama-c.com/-/project/1056/uploads/043312a7a70961338479016ac535c706/why3find-1.2.0.tbz";
+    hash = "sha256-eslkMBo0i0+Oy8jW9eRNuyGXuwkV6eeYcxZm5MfgA6w=";
+  };
+
+  propagatedBuildInputs = [
+    dune-site
+    terminal_size
+    why3
+    yojson
+    zmq
+  ];
+
+  meta = {
+    description = "Why3 Package Manager";
+    homepage = "https://git.frama-c.com/pub/why3find";
+    license = lib.licenses.lgpl21Only;
+    maintainers = [ lib.maintainers.vbgl ];
+  };
+}
