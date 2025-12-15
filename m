From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zstd: fix cygwin build
Date: Mon, 15 Dec 2025 02:03:27 +0000
Message-ID: <470897.patch.15b2e4e73223@nixpkgs.nixlore.dev>
In-Reply-To: <470897@nixpkgs.nixlore.dev>
References: <470897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470897/commits/15b2e4e73223d5a1a142f50e7a03e684dba43091
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/compression/zstd/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/tools/compression/zstd/default.nix b/pkgs/tools/compression/zstd/default.nix
index 13da3b9f7de4..a014b652d313 100644
--- a/pkgs/tools/compression/zstd/default.nix
+++ b/pkgs/tools/compression/zstd/default.nix
@@ -111,6 +111,13 @@ stdenv.mkDerivation (finalAttrs: {
     ''
   );
 
+  # replace invalid symlinks when executable suffix is .exe
+  postInstall = lib.optionalString stdenv.hostPlatform.isCygwin ''
+    for link in unzstd zstdcat zstdmt; do
+      ln -sf zstd.exe $bin/bin/$link
+    done
+  '';
+
   outputs = [
     "bin"
     "dev"
