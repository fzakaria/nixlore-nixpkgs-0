From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obitools4: init at 4.5.0
Date: Mon, 28 Sep 2026 18:10:56 +0000
Message-ID: <567970.patch.652254b8d429@nixpkgs.nixlore.dev>
In-Reply-To: <567970@nixpkgs.nixlore.dev>
References: <567970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567970/commits/652254b8d429abef2b5f1e76f651992c225a2158
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/obitools4/package.nix | 49 +++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/ob/obitools4/package.nix

diff --git a/pkgs/by-name/ob/obitools4/package.nix b/pkgs/by-name/ob/obitools4/package.nix
new file mode 100644
index 000000000000..7044c7573e1c
--- /dev/null
+++ b/pkgs/by-name/ob/obitools4/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildGoModule,
+  fetchurl,
+  zlib,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "obitools4";
+  version = "4.5.0";
+
+  __structuredAttrs = true;
+
+  src = fetchurl {
+    url = "https://forge.metabarcoding.org/obitools/obitools4/archive/Release_${finalAttrs.version}.tar.gz";
+    hash = "sha256-lV70TyzSbF7OXsljqF/xseRzK8qz4B72UhUWmBubtDU=";
+  };
+
+  vendorHash = "sha256-/xidfRYM15Eftonz4GbfwsrLuOzDO/BK6RSt+otpC+8=";
+
+  buildInputs = [
+    zlib
+  ];
+
+  env = {
+    GOWORK = "off";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+    mkdir -p $out/bin
+    for cmd in cmd/obitools/*/; do
+      go build -trimpath -o $out/bin/$(basename "$cmd") ./$cmd
+    done
+    runHook postBuild
+  '';
+
+  installPhase = ":";
+
+  meta = {
+    description = "Analysis of DNA metabarcoding sequence data";
+    mainProgram = "obiclean";
+    homepage = "https://forge.metabarcoding.org/obitools/obitools4";
+    license = lib.licenses.cecill20;
+    maintainers = [ lib.maintainers.bzizou ];
+    platforms = lib.platforms.linux;
+  };
+
+})
