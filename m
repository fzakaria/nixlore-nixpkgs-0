From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] outline: fix yarn-fix.patch
Date: Fri, 02 Oct 2026 19:30:47 +0000
Message-ID: <569551.patch.153c5c85ac13@nixpkgs.nixlore.dev>
In-Reply-To: <569551@nixpkgs.nixlore.dev>
References: <569551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569551/commits/153c5c85ac1384ba43bb05f86737143a12da497a
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ou/outline/package.nix    | 4 ++--
 pkgs/by-name/ou/outline/yarn-fix.patch | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ou/outline/package.nix b/pkgs/by-name/ou/outline/package.nix
index 35dfc405e2b8..7e879c73d846 100644
--- a/pkgs/by-name/ou/outline/package.nix
+++ b/pkgs/by-name/ou/outline/package.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "outline";
     repo = "outline";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-msFMfjNkpXaJisbTpJMQowyD0KZ5zfvSgTutEeLp9Vk=";
+    hash = "sha256-xFNWxsNrihrcdFqrl1I9RYuIlHufoFtl8IFJhquhJfI=";
 
     # Remove after upstream updates to Yarn 4.15
     # https://github.com/outline/outline/blob/main/package.json#L393
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   offlineCache = yarn-berry_4.fetchYarnBerryDeps {
     inherit (finalAttrs) src missingHashes;
-    hash = "sha256-bEsnu4NL/Dgv6yPXXvV/4uMvQ7Sc9eDfeAD2fhFCB98=";
+    hash = "sha256-rgqRRWZdy938rPuTV+E1pWfJ6O1w6Z3F84qlGUZgorM=";
   };
 
   buildPhase = ''
diff --git a/pkgs/by-name/ou/outline/yarn-fix.patch b/pkgs/by-name/ou/outline/yarn-fix.patch
index 8cf711edfe98..8b3c2f8d3303 100644
--- a/pkgs/by-name/ou/outline/yarn-fix.patch
+++ b/pkgs/by-name/ou/outline/yarn-fix.patch
@@ -1,9 +1,9 @@
 --- a/.yarnrc.yml
 +++ b/.yarnrc.yml
-@@ -12,3 +12,6 @@ npmPreapprovedPackages:
- npmAuditIgnoreAdvisories:
+@@ -13,3 +13,6 @@ npmAuditIgnoreAdvisories:
    - "1113517" # GHSA-mw96-cpmx-2vgc rollup <2.80.0 path traversal (workbox-build, build-time)
    - "1113686" # GHSA-5c6j-r48x-rmvq serialize-javascript RCE (@rollup/plugin-terser, build-time)
+   - "1124334" # GHSA-mh99-v99m-4gvg brace-expansion DoS is a false positive
 +
 +approvedGitRepositories:
 +  - "**"
