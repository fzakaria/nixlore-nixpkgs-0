From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] minimal-bootstrap/writeTextFile: avoid an extra dirOf call
Date: Sun, 26 Jul 2026 21:16:05 +0000
Message-ID: <546067.patch.018f499f0986@nixpkgs.nixlore.dev>
In-Reply-To: <546067@nixpkgs.nixlore.dev>
References: <546067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546067/commits/018f499f0986951fc320eb68e16e73c68170fe1d
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/minimal-bootstrap/utils.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/utils.nix b/pkgs/os-specific/linux/minimal-bootstrap/utils.nix
index 076dcf8354be..bb7959504a59 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/utils.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/utils.nix
@@ -77,7 +77,7 @@ rec {
           ''
             target=''${out}''${destination}
           ''
-          + lib.optionalString (dirOf destination == ".") ''
+          + lib.optionalString (destination == "") ''
             mkdir -p ''${out}''${destinationDir}
           ''
           + ''
