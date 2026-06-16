From: "3JlOy_PYCCKUI" <3jl0y_pycckui@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xd: build with webui
Date: Tue, 16 Jun 2026 05:43:37 +0000
Message-ID: <532193.patch.29798118a9fe@nixpkgs.nixlore.dev>
In-Reply-To: <532193@nixpkgs.nixlore.dev>
References: <532193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532193/commits/29798118a9fe2325412c1480faeab616bd19ca36
X-GitHub-Login: 3JlOy-PYCCKUi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xd/xd/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/xd/xd/package.nix b/pkgs/by-name/xd/xd/package.nix
index 9df5c61090ca..53a9623fa332 100644
--- a/pkgs/by-name/xd/xd/package.nix
+++ b/pkgs/by-name/xd/xd/package.nix
@@ -20,6 +20,14 @@ buildGoModule (finalAttrs: {
 
   nativeCheckInputs = [ perl ];
 
+  preBuild = ''
+    make webui
+  '';
+
+  tags = [
+    "webui"
+  ];
+
   postInstall = ''
     ln -s $out/bin/XD $out/bin/XD-CLI
   '';
