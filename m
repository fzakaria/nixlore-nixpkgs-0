From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixosTests.kmscon: wait for default target before waiting for the text
Date: Sat, 11 Apr 2026 02:05:10 +0000
Message-ID: <508807.patch.832a681c96bf@nixpkgs.nixlore.dev>
In-Reply-To: <508807@nixpkgs.nixlore.dev>
References: <508807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508807/commits/832a681c96bf753a44a9964d966aa4e199a17779
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/kmscon.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/kmscon.nix b/nixos/tests/kmscon.nix
index 1c67a16af2ba..f0fb27d9b0d5 100644
--- a/nixos/tests/kmscon.nix
+++ b/nixos/tests/kmscon.nix
@@ -31,7 +31,7 @@
   enableOCR = true;
 
   testScript = ''
-    machine.start()
+    machine.wait_for_unit("default.target")
 
     with subtest("ensure we can open a tty"):
       machine.wait_for_text("alice@machine")
