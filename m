From: "Willy" <jemand771@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubectl-df-pv: rename executable to fit kubectl plugin expectations
Date: Mon, 07 Dec 2026 21:21:10 +0000
Message-ID: <598936.patch.0f9df3e6a132@nixpkgs.nixlore.dev>
In-Reply-To: <598936@nixpkgs.nixlore.dev>
References: <598936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598936/commits/0f9df3e6a132549cbf32efb713a6b243c28b7d7e
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

callable as `kubectl df-pv`
---
 pkgs/by-name/ku/kubectl-df-pv/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ku/kubectl-df-pv/package.nix b/pkgs/by-name/ku/kubectl-df-pv/package.nix
index 9fa5a3e3736b..156be6914fbb 100644
--- a/pkgs/by-name/ku/kubectl-df-pv/package.nix
+++ b/pkgs/by-name/ku/kubectl-df-pv/package.nix
@@ -17,9 +17,13 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-Xz8ePhvo0yikpIf9b/7DjZHYWynwNFoL0juohyflZEg=";
 
+  postInstall = ''
+    mv $out/bin/df-pv $out/bin/kubectl-df_pv
+  '';
+
   meta = {
     description = "df-like utility for persistent volumes on Kubernetes";
-    mainProgram = "df-pv";
+    mainProgram = "kubectl-df_pv";
     homepage = "https://github.com/yashbhutwala/kubectl-df-pv";
     changelog = "https://github.com/yashbhutwala/kubectl-df-pv/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
