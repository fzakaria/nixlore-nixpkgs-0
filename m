From: "Marc Jakobi" <marc@jakobi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gradle: handle missing release version in dependencies
Date: Wed, 17 Dec 2025 13:08:18 +0000
Message-ID: <471661.patch.96e5bca0128b@nixpkgs.nixlore.dev>
In-Reply-To: <471661@nixpkgs.nixlore.dev>
References: <471661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471661/commits/96e5bca0128b83e0df48b3c05ede9c59c39c3332
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/build-managers/gradle/fetch-deps.nix            | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/build-managers/gradle/fetch-deps.nix b/pkgs/development/tools/build-managers/gradle/fetch-deps.nix
index 9bb4686072fa..36c5124f3a8a 100644
--- a/pkgs/development/tools/build-managers/gradle/fetch-deps.nix
+++ b/pkgs/development/tools/build-managers/gradle/fetch-deps.nix
@@ -176,14 +176,14 @@ let
                   uniqueVersions' = map (x: x.version) uniqueVersionFiles;
                   releaseVersions = map (x: x.version) (builtins.filter (x: !x.isSnapshot) uniqueVersionFiles);
                   latestVer = v.latest or v.release or (lib.last uniqueVersions');
-                  releaseVer = v.release or (lib.last releaseVersions);
+                  releaseVer = v.release or (if releaseVersions != [ ] then lib.last releaseVersions else null);
 
                   # The very latest version isn't necessarily used by Gradle, so it may not be present in the MITM data.
                   # In order to generate better metadata xml, if the latest version is known but wasn't fetched by Gradle,
                   # add it anyway.
                   uniqueVersions =
                     uniqueVersions'
-                    ++ lib.optional (!builtins.elem releaseVer uniqueVersions') releaseVer
+                    ++ lib.optional (releaseVer != null && !builtins.elem releaseVer uniqueVersions') releaseVer
                     ++ lib.optional (!builtins.elem latestVer uniqueVersions' && releaseVer != latestVer) latestVer;
 
                   lastUpdated =
@@ -235,7 +235,7 @@ let
                   ''
                 else
                   assert !containsSpecialXmlChars latestVer;
-                  assert !containsSpecialXmlChars releaseVer;
+                  assert releaseVer == null || !containsSpecialXmlChars releaseVer;
                   ''
                     <?xml version="1.0" encoding="UTF-8"?>
                     <metadata modelVersion="1.1.0">
@@ -243,7 +243,7 @@ let
                       <artifactId>${artifactId}</artifactId>
                       <versioning>
                         <latest>${latestVer}</latest>
-                        <release>${releaseVer}</release>
+                    ${lib.optionalString (releaseVer != null) "    <release>${releaseVer}</release>"}
                         <versions>
                     ${builtins.concatStringsSep "\n" (map (x: "      <version>${x}</version>") uniqueVersions)}
                         </versions>
