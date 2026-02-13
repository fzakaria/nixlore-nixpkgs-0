From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/25] kubevela: move env variable(s) into env for structuredAttrs
Date: Fri, 13 Feb 2026 11:02:10 +0000
Message-ID: <490081.patch.3ac5d0fb39e7@nixpkgs.nixlore.dev>
In-Reply-To: <490081@nixpkgs.nixlore.dev>
References: <490081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490081/commits/3ac5d0fb39e71c9c93542e34a93703c82b057bf1
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubevela/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ku/kubevela/package.nix b/pkgs/by-name/ku/kubevela/package.nix
index e74d1f37bb10..d1fb27efb2bb 100644
--- a/pkgs/by-name/ku/kubevela/package.nix
+++ b/pkgs/by-name/ku/kubevela/package.nix
@@ -30,10 +30,11 @@ buildGoModule (finalAttrs: {
 
   subPackages = [ "references/cmd/cli" ];
 
-  env.CGO_ENABLED = 0;
-
-  # Workaround for permission issue in shell completion
-  HOME = "$TMPDIR";
+  env = {
+    CGO_ENABLED = 0;
+    # Workaround for permission issue in shell completion
+    HOME = "$TMPDIR";
+  };
 
   installPhase = ''
     runHook preInstall
