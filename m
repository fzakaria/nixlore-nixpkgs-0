From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nasctui: init at 1.0.4
Date: Thu, 12 Feb 2026 13:52:29 +0000
Message-ID: <489795.patch.117aabf968dd@nixpkgs.nixlore.dev>
In-Reply-To: <489795@nixpkgs.nixlore.dev>
References: <489795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489795/commits/117aabf968dd437086e239d2619d8420fe7b77f0
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nasctui/package.nix | 45 +++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/na/nasctui/package.nix

diff --git a/pkgs/by-name/na/nasctui/package.nix b/pkgs/by-name/na/nasctui/package.nix
new file mode 100644
index 000000000000..854730a17c13
--- /dev/null
+++ b/pkgs/by-name/na/nasctui/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  pkg-config,
+  libqalculate,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "nasctui";
+  version = "1.0.4";
+
+  src = fetchFromGitHub {
+    owner = "parnoldx";
+    repo = "nascTUI";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-h9tdoQv/Uj9r3RSvmUBGa+aFHxAlhpy4yIrKhrg/aAE=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/src";
+
+  vendorHash = "sha256-ys9VEv8PisvO9UCD6M3aLrJeF88ZNAUATxyTVV02z44=";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    libqalculate
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "Do maths like a normal person - A terminal calculator";
+    homepage = "https://github.com/parnoldx/nascTUI";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ matthewcroughan ];
+    mainProgram = "nasc";
+    platforms = lib.platforms.linux;
+  };
+})
