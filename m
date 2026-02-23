From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] firefox_decrypt: run tests
Date: Mon, 23 Feb 2026 10:59:05 +0000
Message-ID: <493279.patch.d29f09380139@nixpkgs.nixlore.dev>
In-Reply-To: <493279@nixpkgs.nixlore.dev>
References: <493279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493279/commits/d29f09380139a3cabe7165b13f400ebb382d87b9
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firefox_decrypt/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/fi/firefox_decrypt/package.nix b/pkgs/by-name/fi/firefox_decrypt/package.nix
index d69f874cffdf..a5c569f262d7 100644
--- a/pkgs/by-name/fi/firefox_decrypt/package.nix
+++ b/pkgs/by-name/fi/firefox_decrypt/package.nix
@@ -33,6 +33,17 @@ python3Packages.buildPythonApplication (finalAttrs: {
     (lib.makeLibraryPath [ nss ])
   ];
 
+  checkPhase = ''
+    runHook preCheck
+
+    patchShebangs tests
+    (cd tests && ${
+      if stdenv.hostPlatform.isDarwin then "DYLD_LIBRARY_PATH" else "LD_LIBRARY_PATH"
+    }=${lib.makeLibraryPath [ nss ]} ./run_all)
+
+    runHook postCheck
+  '';
+
   passthru = {
     tests = {
       inherit (nixosTests) firefox_decrypt;
