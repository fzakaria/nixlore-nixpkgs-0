From: "h" <h@h.wer.ee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goreleaser: fix reproducibility
Date: Thu, 10 Dec 2026 09:37:52 +0000
Message-ID: <600256.patch.0824d35be33e@nixpkgs.nixlore.dev>
In-Reply-To: <600256@nixpkgs.nixlore.dev>
References: <600256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600256/commits/0824d35be33eed4a2bb529aa913e17db1881ab3d
X-GitHub-Login: hello-smile6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goreleaser/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/goreleaser/package.nix b/pkgs/by-name/go/goreleaser/package.nix
index e0c68b5b32cf..1b0626cde4d2 100644
--- a/pkgs/by-name/go/goreleaser/package.nix
+++ b/pkgs/by-name/go/goreleaser/package.nix
@@ -22,7 +22,14 @@ buildGo127Module (finalAttrs: {
     hash = "sha256-IWe/MJ1msbb9E2N2afHGif9B1FS5eH6GfWeJ4RRVtEQ=";
   };
 
-  vendorHash = "sha256-oaPXv/GEJqnAza6+wZAXwQ02Qh/LhkzEAA7Bj9BRhig=";
+  vendorHash = "sha256-VLp2ojMM+hHAi7oh/+3gUdfiRh+qE9yLl+5ArD7Vcjs=";
+
+  overrideModAttrs = {
+    postBuild = ''
+      substituteInPlace vendor/github.com/muesli/mango/mango.go \
+        --replace-fail "time.Now()" "time.Date(1970, 1, 1, 0, 0, 0, 0, time.UTC)"
+    '';
+  };
 
   ldflags = [
     "-s"
