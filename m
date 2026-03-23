From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rustPlatform.importCargoLock: switch if/else statements
Date: Mon, 23 Mar 2026 16:55:20 +0000
Message-ID: <502718.patch.c3f361772d1c@nixpkgs.nixlore.dev>
In-Reply-To: <502718@nixpkgs.nixlore.dev>
References: <502718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502718/commits/c3f361772d1c3f53b2eb9875384d8b5f380ddcfe
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now they are in the same order as the same check above
---
 pkgs/build-support/rust/import-cargo-lock.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
index f668cb5bac05..9c172c7842f8 100644
--- a/pkgs/build-support/rust/import-cargo-lock.nix
+++ b/pkgs/build-support/rust/import-cargo-lock.nix
@@ -283,12 +283,12 @@ let
             mkdir -p $out/.cargo
 
             ${
-              if lockFile != null then
-                "ln -s ${lockFile} $out/Cargo.lock"
-              else
+              if lockFile == null then
                 ''
                   printf "%s" "$lockFileContents" > "$out/Cargo.lock"
                 ''
+              else
+                "ln -s ${lockFile} $out/Cargo.lock"
             }
 
             cat > $out/.cargo/config.toml <<EOF
