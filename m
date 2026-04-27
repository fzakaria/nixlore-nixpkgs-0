From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] tests.trivial-builders.writeTextFile.weird-name: use postInstallCheck
Date: Mon, 27 Apr 2026 15:43:36 +0000
Message-ID: <514080.patch.4bd303c66eda@nixpkgs.nixlore.dev>
In-Reply-To: <514080@nixpkgs.nixlore.dev>
References: <514080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514080/commits/4bd303c66eda13e092642e08be2dece05e016a16
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/trivial-builders/test/write-text-file.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/trivial-builders/test/write-text-file.nix b/pkgs/build-support/trivial-builders/test/write-text-file.nix
index ff57564e3aa9..fe9a2a7fefbd 100644
--- a/pkgs/build-support/trivial-builders/test/write-text-file.nix
+++ b/pkgs/build-support/trivial-builders/test/write-text-file.nix
@@ -46,7 +46,7 @@ lib.recurseIntoAttrs {
     name = "weird-names";
     destination = "/etc/${veryWeirdName}";
     text = "passed!";
-    checkPhase = ''
+    derivationArgs.postInstallCheck = ''
       # intentionally hardcode everything here, to make sure
       # Nix does not mess with file paths
 
