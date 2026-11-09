From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] aws-lc: fix pkgsStatic build
Date: Mon, 09 Nov 2026 19:12:04 +0000
Message-ID: <585649.patch.98cd0b929959@nixpkgs.nixlore.dev>
In-Reply-To: <585649@nixpkgs.nixlore.dev>
References: <585649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585649/commits/98cd0b92995955beaf80648f233f2bdeca55bac1
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

read_symbols.go runs on the build platform, so take go from
depsBuildBuild. The host-targeting go tried to link through
x86_64-unknown-linux-musl-gcc, which isn't in runCommand's PATH.

Assisted-by: Cursor (Claude Opus 5.5)
---
 pkgs/by-name/aw/aws-lc/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/aw/aws-lc/package.nix b/pkgs/by-name/aw/aws-lc/package.nix
index e34bc4a76cf2..7e9fd07f3e13 100644
--- a/pkgs/by-name/aw/aws-lc/package.nix
+++ b/pkgs/by-name/aw/aws-lc/package.nix
@@ -29,10 +29,9 @@ let
     runCommand "aws-lc-symbols"
       {
         inherit (aws-lc) src;
-        nativeBuildInputs = [
-          writableTmpDirAsHomeHook
-          go
-        ];
+        nativeBuildInputs = [ writableTmpDirAsHomeHook ];
+        # read_symbols.go runs on the build platform
+        depsBuildBuild = [ go ];
       }
       ''
         cd "$src"
