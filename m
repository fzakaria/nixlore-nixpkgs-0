From: "h" <h@h.wer.ee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nfpm: fix reproducibility
Date: Thu, 10 Dec 2026 10:14:56 +0000
Message-ID: <600270.patch.e4375d334e33@nixpkgs.nixlore.dev>
In-Reply-To: <600270@nixpkgs.nixlore.dev>
References: <600270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600270/commits/e4375d334e33624ac8cd148077d87ca4097c45b0
X-GitHub-Login: hello-smile6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nf/nfpm/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/nf/nfpm/package.nix b/pkgs/by-name/nf/nfpm/package.nix
index 79f01684014b..b3fef6b671cc 100644
--- a/pkgs/by-name/nf/nfpm/package.nix
+++ b/pkgs/by-name/nf/nfpm/package.nix
@@ -18,7 +18,14 @@ buildGoModule (finalAttrs: {
     hash = "sha256-1gp6OfFe3wxuZD1NgDTJnoAktfIX/ohMJ8u+gOTL9T8=";
   };
 
-  vendorHash = "sha256-J9PdbngHNgnhv+s53/E5hY41Cn9BQzv1jAAO33+8rTA=";
+  vendorHash = "sha256-U0G/P+1+cY3GEUXr+LoXQRSv6vVrAH/xE0oOI5GMsCU=";
+
+  overrideModAttrs = {
+    postBuild = ''
+      substituteInPlace vendor/github.com/muesli/mango/mango.go \
+        --replace-fail "time.Now()" "time.Date(1970, 1, 1, 0, 0, 0, 0, time.UTC)"
+    '';
+  };
 
   ldflags = [
     "-s"
