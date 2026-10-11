From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] samurai: fix darwin build by clearing LDLIBS
Date: Sun, 11 Oct 2026 23:46:32 +0000
Message-ID: <573015.patch.1eabdfdbfd34@nixpkgs.nixlore.dev>
In-Reply-To: <573015@nixpkgs.nixlore.dev>
References: <573015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573015/commits/1eabdfdbfd342f6cdcbd36639de2fc9f7a12702e
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin doesn't support -lrt
---
 pkgs/by-name/sa/samurai/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/sa/samurai/package.nix b/pkgs/by-name/sa/samurai/package.nix
index 72d1c78e3c93..a2912aaf1d82 100644
--- a/pkgs/by-name/sa/samurai/package.nix
+++ b/pkgs/by-name/sa/samurai/package.nix
@@ -19,6 +19,9 @@ stdenv.mkDerivation (finalAttrs: {
   makeFlags = [
     "DESTDIR="
     "PREFIX=${placeholder "out"}"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    "LDLIBS="
   ];
 
   passthru.updateScript = nix-update-script { };
