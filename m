From: "Hoang Nguyen" <folliekazetani@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] httm: only installed recommended optional Bash scripts
Date: Tue, 03 Mar 2026 04:57:59 +0000
Message-ID: <496091.patch.6427c56510b7@nixpkgs.nixlore.dev>
In-Reply-To: <496091@nixpkgs.nixlore.dev>
References: <496091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496091/commits/6427c56510b732d66697d34f77862e04184b7ed9
X-GitHub-Login: folliehiyuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/httm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ht/httm/package.nix b/pkgs/by-name/ht/httm/package.nix
index 80b571885039..08c19980878c 100644
--- a/pkgs/by-name/ht/httm/package.nix
+++ b/pkgs/by-name/ht/httm/package.nix
@@ -28,8 +28,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   postInstall = ''
     installManPage httm.1
 
-    for script in scripts/*.bash; do
-      install -Dm755 "$script" "$out/bin/$(basename "$script" .bash)"
+    for script in bowie equine nicotine ounce; do
+      install -Dm755 "scripts/$script.bash" "$out/bin/$script"
     done
 
     install -Dm644 README.md $out/share/doc/README.md
