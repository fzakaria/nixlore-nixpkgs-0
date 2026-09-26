From: "Dhananjay Balan" <mail@dbalan.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kitinerary: expose kitiberary-extractor binary from the package
Date: Sat, 26 Sep 2026 21:01:07 +0000
Message-ID: <567243.patch.291800897d02@nixpkgs.nixlore.dev>
In-Reply-To: <567243@nixpkgs.nixlore.dev>
References: <567243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567243/commits/291800897d021df6df7e999509a2cdaaffdc651a
X-GitHub-Login: dbalan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This binary is useful for parsing documents directly without launching
the GUI application.

Setting the main application to kitinerary-extractor since it does not
expose any other binaries.
---
 pkgs/kde/gear/kitinerary/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/kde/gear/kitinerary/default.nix b/pkgs/kde/gear/kitinerary/default.nix
index 28710c095fcc..85c5991e30b6 100644
--- a/pkgs/kde/gear/kitinerary/default.nix
+++ b/pkgs/kde/gear/kitinerary/default.nix
@@ -18,4 +18,14 @@ mkKdeDerivation {
     libphonenumber
     protobuf
   ];
+
+  preFixup = ''
+    test -x "$out/libexec/kf6/kitinerary-extractor"
+    mkdir -p "$out/bin"
+    ln -s "$out/libexec/kf6/kitinerary-extractor" \
+      "$out/bin/kitinerary-extractor"
+  '';
+
+  meta.mainProgram = "kitinerary-extractor";
+
 }
