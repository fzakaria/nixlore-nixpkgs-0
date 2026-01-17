From: "Maevi" <me@maevi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] rke2_1_31: mark as broken and add dummy helmJobVersion
Date: Sat, 17 Jan 2026 22:48:07 +0000
Message-ID: <481167.patch.b4e1fca818bf@nixpkgs.nixlore.dev>
In-Reply-To: <481167@nixpkgs.nixlore.dev>
References: <481167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481167/commits/b4e1fca818bf680de9e08990ff452d385a562c16
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although `rke2_1_31` is EOL, we need to define `helmJobVersion` for it
to avoid evaluation errors with the updated builder. The variable is not
available for `rke2_1_31`, so an empty string is used.

The package still builds but is marked as broken as it has limited
functionality and failed module tests.

Related: 94d30d89aaf528519a5dd6ffd2614d273b36e2f9
Not-cherry-picked-because: Package is EOL and removed from unstable
---
 pkgs/applications/networking/cluster/rke2/1_31/versions.nix | 1 +
 pkgs/applications/networking/cluster/rke2/default.nix       | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/pkgs/applications/networking/cluster/rke2/1_31/versions.nix b/pkgs/applications/networking/cluster/rke2/1_31/versions.nix
index 54a5f5dc157c..51fe497442f2 100644
--- a/pkgs/applications/networking/cluster/rke2/1_31/versions.nix
+++ b/pkgs/applications/networking/cluster/rke2/1_31/versions.nix
@@ -8,5 +8,6 @@
   pauseVersion = "3.6";
   ccmVersion = "v1.31.14-0.20251010190929-c49b201b7cf5-build20251017";
   dockerizedVersion = "v1.31.14-rke2r1";
+  helmJobVersion = "";
   imagesVersions = with builtins; fromJSON (readFile ./images-versions.json);
 }
diff --git a/pkgs/applications/networking/cluster/rke2/default.nix b/pkgs/applications/networking/cluster/rke2/default.nix
index ca24152930dc..9ed11a691f25 100644
--- a/pkgs/applications/networking/cluster/rke2/default.nix
+++ b/pkgs/applications/networking/cluster/rke2/default.nix
@@ -16,6 +16,8 @@ rec {
       }
     ) extraArgs).overrideAttrs
       {
+        # limited functionality due to missing version data
+        meta.broken = true;
         meta.knownVulnerabilities = [ "rke2_1_31 has reached end-of-life on 2025-11-11" ];
       };
 
