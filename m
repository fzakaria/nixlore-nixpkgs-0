From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/55] dockerTools: use cacert setup hook
Date: Mon, 02 Nov 2026 06:20:08 +0000
Message-ID: <582104.patch.214e3a4423ea@nixpkgs.nixlore.dev>
In-Reply-To: <582104@nixpkgs.nixlore.dev>
References: <582104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582104/commits/214e3a4423ea23c44737ed697b47bfe1a84e1f75
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/docker/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index 8efa2aedc601..83e4c4a886ed 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -171,8 +171,10 @@ rec {
           inherit outputHash outputHashAlgo;
           outputHashMode = "flat";
 
-          nativeBuildInputs = [ skopeo ];
-          SSL_CERT_FILE = "${cacert.out}/etc/ssl/certs/ca-bundle.crt";
+          nativeBuildInputs = [
+            cacert
+            skopeo
+          ];
 
           sourceURL = "docker://${imageName}@${imageDigest}";
           destNameTag = "${finalImageName}:${finalImageTag}";
