From: "Allsimon" <simon.allegraud@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maven.buildMavenPackage: enable strictDeps and __structuredAttrs by default
Date: Sat, 31 Oct 2026 22:30:59 +0000
Message-ID: <581565.patch.344a62e67647@nixpkgs.nixlore.dev>
In-Reply-To: <581565@nixpkgs.nixlore.dev>
References: <581565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581565/commits/344a62e67647057f268757bc91c91ef0fb63f529
X-GitHub-Login: Allsimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ma/maven/build-maven-package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ma/maven/build-maven-package.nix b/pkgs/by-name/ma/maven/build-maven-package.nix
index 95f825f2acd9..bb76ab9762be 100644
--- a/pkgs/by-name/ma/maven/build-maven-package.nix
+++ b/pkgs/by-name/ma/maven/build-maven-package.nix
@@ -141,6 +141,9 @@ let
       // {
         inherit fetchedMavenDeps;
 
+        strictDeps = args.strictDeps or true;
+        __structuredAttrs = args.__structuredAttrs or true;
+
         nativeBuildInputs = args.nativeBuildInputs or [ ] ++ [
           maven
         ];
