From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] anko: remove test log from output
Date: Mon, 02 Nov 2026 15:52:35 +0000
Message-ID: <582289.patch.84a348da4c10@nixpkgs.nixlore.dev>
In-Reply-To: <582289@nixpkgs.nixlore.dev>
References: <582289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582289/commits/84a348da4c1023316558acbedba33b67c835fa47
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anko/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/an/anko/package.nix b/pkgs/by-name/an/anko/package.nix
index 2304cc5911b3..d2d6eaaee955 100644
--- a/pkgs/by-name/an/anko/package.nix
+++ b/pkgs/by-name/an/anko/package.nix
@@ -22,6 +22,10 @@ buildGoModule (finalAttrs: {
     "-w"
   ];
 
+  postInstall = ''
+    rm "$out/bin/anko_test.log"
+  '';
+
   __darwinAllowLocalNetworking = true;
 
   meta = {
