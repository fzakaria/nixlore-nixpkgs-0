From: "Raymond Douglas" <ray@rmdd.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] littlefedi: init at 26.10.01
Date: Thu, 01 Oct 2026 17:09:14 +0000
Message-ID: <569093.patch.73f3a3ebc699@nixpkgs.nixlore.dev>
In-Reply-To: <569093@nixpkgs.nixlore.dev>
References: <569093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569093/commits/73f3a3ebc6990ad4a0ce45d829edf29eb654ae99
X-GitHub-Login: raylas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/littlefedi/package.nix | 31 ++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/li/littlefedi/package.nix

diff --git a/pkgs/by-name/li/littlefedi/package.nix b/pkgs/by-name/li/littlefedi/package.nix
new file mode 100644
index 000000000000..157703f599d6
--- /dev/null
+++ b/pkgs/by-name/li/littlefedi/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildGoModule,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "littlefedi";
+  version = "26.10.01";
+
+  src = fetchTarball {
+    url = "https://littlefedi.org/downloads/littlefedi-${finalAttrs.version}-source.tar.gz";
+    sha256 = "0glphncxiv2dmfzywrb10l3anz8gkq747xnapxh3rhq8p5x016aw";
+  };
+
+  vendorHash = "sha256-v/59oqxSMfHhnPXL7sJfDvTa+iSzW3PDvEVpDDfFqho=";
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "A lightweight ActivityPub server";
+    mainProgram = "littlefedi";
+    homepage = "https://littlefedi.org";
+    license = with lib.licenses; [
+      mit
+    ];
+    maintainers = with lib.maintainers; [ raylas ];
+  };
+})
