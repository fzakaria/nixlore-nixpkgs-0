From: "Xela" <git@xela.zone>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] grimmory: add aarch64 deps and setup multi-arch gradleUpdateScript
Date: Wed, 18 Nov 2026 20:50:25 +0000
Message-ID: <590066.patch.70f404b8ac06@nixpkgs.nixlore.dev>
In-Reply-To: <590066@nixpkgs.nixlore.dev>
References: <590066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590066/commits/70f404b8ac062833083cdfbfeae495958c7f7a9f
X-GitHub-Login: xela-zone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grimmory/deps.json   | 3 +++
 pkgs/by-name/gr/grimmory/package.nix | 9 +++++++++
 2 files changed, 12 insertions(+)

diff --git a/pkgs/by-name/gr/grimmory/deps.json b/pkgs/by-name/gr/grimmory/deps.json
index e468831abe4b..e6f5724704d0 100644
--- a/pkgs/by-name/gr/grimmory/deps.json
+++ b/pkgs/by-name/gr/grimmory/deps.json
@@ -1136,6 +1136,9 @@
    "module": "sha256-5z5nlODZiUjJIuFuQwt+6ue5zsH/Ys4urEsuVEnOfFA=",
    "pom": "sha256-uQjq5e1ta7oh+Wuk6CEZyBd/RTnT7eGV+LGnSyi7kak="
   },
+  "org/grimmory#pdfium4j/1.2.0/natives-linux-arm64": {
+   "jar": "sha256-DrpGkFkhGm69HW0OiFEFr3b7oZluyCE42O0gbd5Flzw="
+  },
   "org/grimmory#pdfium4j/1.2.0/natives-linux-x64": {
    "jar": "sha256-jFbwg3eizyiXyvg5mOG2JzaROqVjhVDjlBH3E2mF6iI="
   },
diff --git a/pkgs/by-name/gr/grimmory/package.nix b/pkgs/by-name/gr/grimmory/package.nix
index ebb190baf6c1..ef28d4ed6ad4 100644
--- a/pkgs/by-name/gr/grimmory/package.nix
+++ b/pkgs/by-name/gr/grimmory/package.nix
@@ -70,6 +70,15 @@ stdenv.mkDerivation (finalAttrs: {
     "-Dfile.encoding=utf-8"
   ];
 
+  gradleUpdateScript = ''
+    runHook preBuild
+    runHook preGradleUpdate
+
+    TARGETARCH=amd64 gradle nixDownloadDeps
+    TARGETARCH=arm64 gradle nixDownloadDeps
+    runHook postGradleUpdate
+  '';
+
   preConfigure = ''
     cp -r ${finalAttrs.frontend} frontend-dist
     chmod -R u+w frontend-dist
