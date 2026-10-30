From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] singularity: add meta.problems.deprecated
Date: Fri, 30 Oct 2026 09:06:17 +0000
Message-ID: <580880.patch.42cd865965e7@nixpkgs.nixlore.dev>
In-Reply-To: <580880@nixpkgs.nixlore.dev>
References: <580880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580880/commits/42cd865965e787d1a989090e7d0563b071e9426d
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md             |  4 ++++
 .../virtualization/singularity/packages.nix      | 16 +++++++++++++++-
 2 files changed, 19 insertions(+), 1 deletion(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index ee4ff562face..ad023f1c7039 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -468,6 +468,10 @@
 
 - Firefox wrapper now accepts an optional `appDataDir` argument, which sets `MOZ_APP_DATA` to relocate Firefox application data. This is especially useful on macOS 27 and later, where wrapped Firefox applications may be denied access to profiles in traditional application data directory.
 
+- The `singularity` package is deprecated following Sylabs Inc.'s announcing SingularityCE's EOL.
+  SingularityCE 4.6.0 was the last release.
+  Use Apptainer (`apptainer`) instead.
+
 - Swift has been upgraded to Swift 6.3.3 from Swift 5.10.1.
   The Swift packaging has been rewritten.
 
diff --git a/pkgs/applications/virtualization/singularity/packages.nix b/pkgs/applications/virtualization/singularity/packages.nix
index 12e6f4fb22b1..8ba42d9c1b5b 100644
--- a/pkgs/applications/virtualization/singularity/packages.nix
+++ b/pkgs/applications/virtualization/singularity/packages.nix
@@ -68,7 +68,21 @@ let
         ];
 
         extraDescription = " (Sylabs Inc's fork of Singularity, a.k.a. SingularityCE)";
-        extraMeta.homepage = "https://sylabs.io/";
+        extraMeta = {
+          homepage = "https://sylabs.io/";
+          problems = {
+            deprecated = {
+              message = ''
+                Sylabs Inc. has discontinued its development of its fork SingularityCE and the commercial versin SingularityPRO.
+                SingularityCE 4.6.0 was the last release, which incorporates code that was previously part of SingularityPRO only.
+                Use Apptainer (`apptainer`) instead.
+              '';
+              urls = [
+                "https://sylabs.io/"
+              ];
+            };
+          };
+        };
       })
       {
         # Sylabs SingularityCE builders defaults to set the SUID flag
