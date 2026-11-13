From: "robsach" <github@robsach.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] slit: init at 1.3.0-unstable-2022-08-06
Date: Fri, 13 Nov 2026 00:23:23 +0000
Message-ID: <587441.patch.28645ccbfedb@nixpkgs.nixlore.dev>
In-Reply-To: <587441@nixpkgs.nixlore.dev>
References: <587441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587441/commits/28645ccbfedb6eaa9179f3659a313df633874d84
X-GitHub-Login: robsach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slit/package.nix | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/sl/slit/package.nix

diff --git a/pkgs/by-name/sl/slit/package.nix b/pkgs/by-name/sl/slit/package.nix
new file mode 100644
index 000000000000..e0faa14bcfdc
--- /dev/null
+++ b/pkgs/by-name/sl/slit/package.nix
@@ -0,0 +1,32 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "slit";
+  version = "1.3.0-unstable-2022-08-06";
+
+  src = fetchFromGitHub {
+    owner = "tigrawap";
+    repo = "slit";
+    rev = "d18e9c338415880d7fd6cfd20505aa461466f81e";
+    hash = "sha256-BP91sMtOD/ntX8SoZAxTlU+6Ek25PHCfBaf/jcR/iy4=";
+  };
+
+  vendorHash = "sha256-Ryx+O0wj95SkouYZbRErvw5wanw3cJo2kiXmk9l3YFg=";
+
+  meta = {
+    description = "Modern $PAGER for noisy logs";
+    homepage = "https://github.com/tigrawap/slit";
+    license = lib.licenses.mit;
+    mainProgram = "slit";
+    maintainers = with lib.maintainers; [
+      robsach
+    ];
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+})
