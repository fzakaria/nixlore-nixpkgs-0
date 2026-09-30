From: "Sulroy" <kimiio@kimiio.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ddccontrol-dbgen: init at ${ddccontrol.version}
Date: Wed, 30 Sep 2026 07:30:02 +0000
Message-ID: <568517.patch.af309d9c1ede@nixpkgs.nixlore.dev>
In-Reply-To: <568517@nixpkgs.nixlore.dev>
References: <568517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568517/commits/af309d9c1ede302f6f58899f9fa0345d84e180e2
X-GitHub-Login: Sulroy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dd/ddccontrol-dbgen/package.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)
 create mode 100644 pkgs/by-name/dd/ddccontrol-dbgen/package.nix

diff --git a/pkgs/by-name/dd/ddccontrol-dbgen/package.nix b/pkgs/by-name/dd/ddccontrol-dbgen/package.nix
new file mode 100644
index 000000000000..2e880fa083f5
--- /dev/null
+++ b/pkgs/by-name/dd/ddccontrol-dbgen/package.nix
@@ -0,0 +1,20 @@
+{
+  rustPlatform,
+  ddccontrol,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "ddccontrol-dbgen";
+  inherit (ddccontrol)
+    version
+    src
+    cargoDeps
+    meta
+    ;
+  __structuredAttrs = true;
+
+  cargoBuildFlags = [
+    "--package"
+    "ddccontrol-dbgen"
+  ];
+})
