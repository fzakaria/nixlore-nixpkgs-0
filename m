From: "AkechiShiro" <14914796+AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] tkey-verification : init at 1.0.0
Date: Mon, 12 Jan 2026 14:27:29 +0000
Message-ID: <479367.patch.4ac2fe5af995@nixpkgs.nixlore.dev>
In-Reply-To: <479367@nixpkgs.nixlore.dev>
References: <479367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479367/commits/4ac2fe5af9951ed8aabec1a3de6432b8728e57cb
X-GitHub-Login: pblgomez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: pingu <nor@acorneroftheweb.com>
---
 pkgs/by-name/tk/tkey-verification/package.nix | 42 +++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/tk/tkey-verification/package.nix

diff --git a/pkgs/by-name/tk/tkey-verification/package.nix b/pkgs/by-name/tk/tkey-verification/package.nix
new file mode 100644
index 000000000000..e2cca4bd5959
--- /dev/null
+++ b/pkgs/by-name/tk/tkey-verification/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "tkey-verification";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "tillitis";
+    repo = "tkey-verification";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-WoV0AsMWMupRW+rJpsD28zGdASzeqQmIu9OGvFNcSW4=";
+  };
+
+  vendorHash = "sha256-ikCn68wh+46KCEAHjlt7ATrIcPyIpL/WwR0b0rfdWfY=";
+
+  subPackages = [
+    "cmd/tkey-verification"
+  ];
+
+  ldflags = [
+    "-w"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  meta = {
+    description = "Vendor signing and user verification of TKey genuineness";
+    homepage = "https://tillitis.se/app/tkey-device-verification/";
+    downloadPage = "https://github.com/tillitis/tkey-verification/releases";
+    license = [
+      lib.licenses.bsd2
+      # GPL2Only binaries
+      lib.licenses.gpl2Only
+    ];
+    changelog = "https://github.com/tillitis/tkey-verification/releases/tag/${finalAttrs.src.tag}";
+    maintainers = [ lib.maintainers.akechishiro ];
+    platforms = lib.platforms.all;
+  };
+})
