From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kcgi: add check
Date: Wed, 04 Mar 2026 09:04:21 +0000
Message-ID: <496521.patch.f46eb373ddd7@nixpkgs.nixlore.dev>
In-Reply-To: <496521@nixpkgs.nixlore.dev>
References: <496521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496521/commits/f46eb373ddd7eaf410b811b1ba9fde2ca032838f
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kc/kcgi/package.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/by-name/kc/kcgi/package.nix b/pkgs/by-name/kc/kcgi/package.nix
index d93db82ba097..643f1f1218f7 100644
--- a/pkgs/by-name/kc/kcgi/package.nix
+++ b/pkgs/by-name/kc/kcgi/package.nix
@@ -6,6 +6,7 @@
   bmake,
   zlib,
   libbsd,
+  curl,
   nix-update-script,
 }:
 
@@ -31,6 +32,18 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   buildInputs = [ zlib ] ++ lib.optionals stdenv.hostPlatform.isLinux [ libbsd ];
 
+  nativeCheckInputs = [ bmake ];
+  checkInputs = [ curl ];
+  doCheck = true;
+
+  checkPhase = ''
+    runHook preCheck
+
+    bmake regress
+
+    runHook postCheck
+  '';
+
   dontAddPrefix = true;
 
   installFlags = [ "DESTDIR=$(out)" ];
