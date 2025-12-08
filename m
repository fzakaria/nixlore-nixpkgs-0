From: "Thomas Gebert" <thomas@gebert.app>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] Add support for commandbox.
Date: Mon, 08 Dec 2025 06:01:10 +0000
Message-ID: <468885.patch.e416c0e82b2c@nixpkgs.nixlore.dev>
In-Reply-To: <468885@nixpkgs.nixlore.dev>
References: <468885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468885/commits/e416c0e82b2c0d2fe972e4f1244bfba08970023c
X-GitHub-Login: Tombert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/commandbox/package.nix | 50 ++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/co/commandbox/package.nix

diff --git a/pkgs/by-name/co/commandbox/package.nix b/pkgs/by-name/co/commandbox/package.nix
new file mode 100644
index 000000000000..0f6df1001587
--- /dev/null
+++ b/pkgs/by-name/co/commandbox/package.nix
@@ -0,0 +1,50 @@
+{ lib
+, stdenvNoCC
+, fetchzip
+, makeWrapper
+, jdk11_headless
+}:
+
+let
+  version = "6.2.1";
+in
+stdenvNoCC.mkDerivation rec {
+  pname = "commandbox";
+  inherit version;
+
+  src = fetchzip {
+    url = "https://downloads.ortussolutions.com/ortussolutions/commandbox/${version}/commandbox-bin-${version}.zip";
+    sha256 = "sha256-2+KvhdKhP2u1YqLN28AA2n4cdPQp4wgaOrpgqS7JFp8=";
+    stripRoot = false;
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp box $out/bin/box
+    chmod +x $out/bin/box
+
+    # Ensure a JRE is in PATH; CommandBox requires Java 8+,
+    # and docs recommend Java 11 with preliminary support for 17+. :contentReference[oaicite:2]{index=2}
+    wrapProgram $out/bin/box \
+      --prefix PATH : ${jdk11_headless}/bin
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "CommandBox CFML CLI, package manager, and embedded CFML server";
+    homepage    = "https://www.ortussolutions.com/products/commandbox";
+    license     = licenses.asl20;
+    platforms   = platforms.linux;
+    mainProgram = "box";
+    maintainers = with lib.maintainers; [
+      tombert
+    ];
+  };
+}
