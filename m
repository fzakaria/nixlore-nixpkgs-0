From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/27] nixos/tests/kopia: use runCommand for the snapshot source fixture
Date: Fri, 27 Feb 2026 16:46:21 +0000
Message-ID: <494870.patch.093efa574335@nixpkgs.nixlore.dev>
In-Reply-To: <494870@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870/commits/093efa5743358608afaf3592bd69341f0b33885b
X-GitHub-Login: efficacy38
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/kopia.nix | 17 ++++++-----------
 1 file changed, 6 insertions(+), 11 deletions(-)

diff --git a/nixos/tests/kopia.nix b/nixos/tests/kopia.nix
index ca222666359f..273c975a7ae3 100644
--- a/nixos/tests/kopia.nix
+++ b/nixos/tests/kopia.nix
@@ -7,17 +7,12 @@ let
   webdavPasswordFile = "${pkgs.writeText "webdav-password" "kopia-webdav-pass"}";
   sftpPasswordFile = "${pkgs.writeText "sftp-password" "kopia-sftp-pass"}";
 
-  testDir = pkgs.stdenvNoCC.mkDerivation {
-    name = "test-files-to-backup";
-    unpackPhase = "true";
-    installPhase = ''
-      mkdir $out
-      echo some_file > $out/some_file
-      echo some_other_file > $out/some_other_file
-      mkdir $out/a_dir
-      echo a_file > $out/a_dir/a_file
-    '';
-  };
+  testDir = pkgs.runCommand "test-files-to-backup" { } ''
+    mkdir -p $out/a_dir
+    echo some_file > $out/some_file
+    echo some_other_file > $out/some_other_file
+    echo a_file > $out/a_dir/a_file
+  '';
 
   kopiaEnv =
     name: "KOPIA_CONFIG_PATH=/var/lib/kopia/${name}/repository.config KOPIA_PASSWORD=test-password";
