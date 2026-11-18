From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gophish: disable brittle attachment test
Date: Wed, 18 Nov 2026 12:48:24 +0000
Message-ID: <589911.patch.b94f79b65001@nixpkgs.nixlore.dev>
In-Reply-To: <589911@nixpkgs.nixlore.dev>
References: <589911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589911/commits/b94f79b65001a44dc3ffb989403228a1436835fe
X-GitHub-Login: LorenzBischof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/go/gophish/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/go/gophish/package.nix b/pkgs/by-name/go/gophish/package.nix
index 758a7b6e7d61..b05555bc5bcb 100644
--- a/pkgs/by-name/go/gophish/package.nix
+++ b/pkgs/by-name/go/gophish/package.nix
@@ -15,6 +15,12 @@ buildGoModule (finalAttrs: {
     hash = "sha256-6OUhRB2d8k7h9tI3IPKy9f1KoEx1mvGbxQZF1sCngqs=";
   };
 
+  # Go 1.27 changed DEFLATE output, breaking the byte-for-byte ZIP comparison.
+  # https://go.dev/doc/go1.27#compressflatepkgcompressflate
+  preCheck = ''
+    rm models/attachment_test.go
+  '';
+
   vendorHash = "sha256-2seQCVALU35l+aAsfag0W19FWlSTlEsSmxTmKKi3A+0=";
 
   meta = {
