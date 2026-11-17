From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubectl-rook-ceph: 0.9.6 -> 0.10.0
Date: Tue, 17 Nov 2026 00:04:02 +0000
Message-ID: <589250.patch.867f810292a8@nixpkgs.nixlore.dev>
In-Reply-To: <589250@nixpkgs.nixlore.dev>
References: <589250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589250/commits/867f810292a8e31fb2834fff73a57240107c982e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubectl-rook-ceph/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ku/kubectl-rook-ceph/package.nix b/pkgs/by-name/ku/kubectl-rook-ceph/package.nix
index 84fb42fe5d1e..61aaf872945d 100644
--- a/pkgs/by-name/ku/kubectl-rook-ceph/package.nix
+++ b/pkgs/by-name/ku/kubectl-rook-ceph/package.nix
@@ -7,16 +7,19 @@
 
 buildGoModule (finalAttrs: {
   pname = "kubectl-rook-ceph";
-  version = "0.9.6";
+  version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "rook";
     repo = "kubectl-rook-ceph";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9keMfpYRtJ49fg8rVtwImPlkVHYKwjKWMtLHxhzUE18=";
+    hash = "sha256-1UgcFRp9XCuteBVrrD0vy4iG44/LU/PFeXPv49ZQtkQ=";
   };
 
-  vendorHash = "sha256-rXSXxSUR/F1eSsGUe1penn9eM2qTcPgE5pZmafQSISU=";
+  vendorHash = "sha256-rWWZRXMrEhMaxorogQqcz2g7KcULMlgQbs+lXDSGY10=";
+
+  # The log completion test starts a local HTTP server.
+  __darwinAllowLocalNetworking = true;
 
   postInstall = ''
     mv $out/bin/cmd $out/bin/kubectl-rook-ceph
