From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qtikz: split qtWrapperArgs properly
Date: Mon, 02 Nov 2026 20:36:54 +0000
Message-ID: <582402.patch.bfde012f9ace@nixpkgs.nixlore.dev>
In-Reply-To: <582402@nixpkgs.nixlore.dev>
References: <582402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582402/commits/bfde012f9ace3e177e92b8b0ddceac7a0c80a39f
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qt/qtikz/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/qt/qtikz/package.nix b/pkgs/by-name/qt/qtikz/package.nix
index 9e06f19576d9..e39065b8d487 100644
--- a/pkgs/by-name/qt/qtikz/package.nix
+++ b/pkgs/by-name/qt/qtikz/package.nix
@@ -70,5 +70,10 @@ stdenv.mkDerivation rec {
     "QCOLLECTIONGENERATORCOMMAND=qhelpgenerator"
   ];
 
-  qtWrapperArgs = [ ''--prefix PATH : "${gnuplot}/bin"'' ];
+  qtWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    "${gnuplot}/bin"
+  ];
 }
