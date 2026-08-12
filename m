From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] unbound: enable strictDeps
Date: Wed, 12 Aug 2026 18:41:46 +0000
Message-ID: <552005.patch.1f6de6089c4c@nixpkgs.nixlore.dev>
In-Reply-To: <552005@nixpkgs.nixlore.dev>
References: <552005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552005/commits/1f6de6089c4c9e150f50435f03d8007ec87f0e84
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unbound/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/un/unbound/package.nix b/pkgs/by-name/un/unbound/package.nix
index 2dba1d12c66d..5aa55fe80fb7 100644
--- a/pkgs/by-name/un/unbound/package.nix
+++ b/pkgs/by-name/un/unbound/package.nix
@@ -7,6 +7,7 @@
   expat,
   flex,
   libevent,
+  bashNonInteractive,
   libsodium,
   protobufc,
   hiredis,
@@ -93,12 +94,15 @@ stdenv.mkDerivation (finalAttrs: {
     nettle
     expat
     libevent
+    bashNonInteractive
   ]
   ++ lib.optionals withSystemd [ systemd ]
   ++ lib.optionals withDoH [ libnghttp2 ]
   ++ lib.optionals withDoQ [ ngtcp2 ]
   ++ lib.optionals withPythonModule [ python ];
 
+  strictDeps = true;
+
   enableParallelBuilding = true;
 
   configureFlags = [
