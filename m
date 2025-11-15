From: "Iwan" <tracnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] midish: init at 1.4.1
Date: Sat, 15 Nov 2025 10:58:56 +0000
Message-ID: <461879.patch.e7d5b2abac08@nixpkgs.nixlore.dev>
In-Reply-To: <461879@nixpkgs.nixlore.dev>
References: <461879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461879/commits/e7d5b2abac0856bc542428a6589b62084bb64641
X-GitHub-Login: iwanb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/midish/package.nix | 37 ++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/mi/midish/package.nix

diff --git a/pkgs/by-name/mi/midish/package.nix b/pkgs/by-name/mi/midish/package.nix
new file mode 100644
index 000000000000..a3ba831b5924
--- /dev/null
+++ b/pkgs/by-name/mi/midish/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  alsa-lib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "midish";
+  version = "1.4.1";
+
+  src = fetchurl {
+    url = "https://midish.org/midish-${finalAttrs.version}.tar.gz";
+    hash = "sha256-f5apBZSXzL17U98nuKSYlgG15eZIY+WQVXGsiW2VGqc=";
+  };
+
+  postPatch = ''
+    substituteInPlace smfplay smfrec \
+      --replace-fail "exec midish" "exec $out/bin/midish"
+  '';
+
+  buildInputs = [ alsa-lib ];
+
+  runtimeDependencies = map lib.getLib [
+    alsa-lib
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "MIDI sequencer/filter for Unix-like operating systems";
+    homepage = "https://midish.org/";
+    license = lib.licenses.bsd1;
+    maintainers = with lib.maintainers; [ iwanb ];
+    platforms = lib.platforms.unix;
+  };
+})
