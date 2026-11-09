From: "takeaship" <spiral.spirit.spider@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bws: fix SQLite linking
Date: Mon, 09 Nov 2026 15:25:53 +0000
Message-ID: <585525.patch.be02912c0d5a@nixpkgs.nixlore.dev>
In-Reply-To: <585525@nixpkgs.nixlore.dev>
References: <585525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585525/commits/be02912c0d5a348f5ecebfe452039026a1f8acad
X-GitHub-Login: takeaship
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add sqlite to buildInputs now that cargoSetupHook forces libsqlite3-sys to use the system library.

Assisted-by: Codex (GPT-6.1)
---
 pkgs/by-name/bw/bws/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/bw/bws/package.nix b/pkgs/by-name/bw/bws/package.nix
index 2af6f2f6a3bb..0e2e7f1c78ba 100644
--- a/pkgs/by-name/bw/bws/package.nix
+++ b/pkgs/by-name/bw/bws/package.nix
@@ -6,6 +6,7 @@
   pkg-config,
   oniguruma,
   openssl,
+  sqlite,
   stdenv,
   python3,
   perl,
@@ -34,6 +35,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     oniguruma
+    sqlite
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     openssl
