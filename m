From: "Philip Munksgaard" <philip@munksgaard.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sneakerweb: init at 1.0.1
Date: Tue, 07 Jul 2026 14:55:16 +0000
Message-ID: <539297.patch.b58dc364e97f@nixpkgs.nixlore.dev>
In-Reply-To: <539297@nixpkgs.nixlore.dev>
References: <539297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539297/commits/b58dc364e97f43dc1d7a387ac011e8775c19ebcb
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/sneakerweb/package.nix | 37 ++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/sn/sneakerweb/package.nix

diff --git a/pkgs/by-name/sn/sneakerweb/package.nix b/pkgs/by-name/sn/sneakerweb/package.nix
new file mode 100644
index 000000000000..979dc502a3b5
--- /dev/null
+++ b/pkgs/by-name/sn/sneakerweb/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromCodeberg,
+  stdenv,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "sneakerweb";
+  version = "1.0.1";
+
+  src = fetchFromCodeberg {
+    owner = "worm-blossom";
+    repo = "sneakerweb";
+    rev = "5b26074b7db7bd5c5200b2ad5263cd79b29134e6";
+    hash = "sha256-QufVMRFu/49M39lJYd3ImlvF+cCWYepx7E/mK3957NY=";
+  };
+
+  cargoHash = "sha256-6miju3dsKTHlyt+YMJEIP+Ygpm/wQGW4EVCe7iwOi08=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "A parallel web transported by physical media";
+    homepage = "https://sneakerweb.org/";
+    license = lib.licenses.OR [
+      lib.licenses.asl20
+      lib.licenses.mit
+    ];
+    maintainers = [ lib.maintainers.munksgaard ];
+    mainProgram = "sneakerweb";
+  };
+})
