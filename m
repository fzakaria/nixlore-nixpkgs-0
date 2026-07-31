From: "Gerhard Schwanzer" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] goshs: fix CVE-2026-5160
Date: Fri, 31 Jul 2026 18:22:48 +0000
Message-ID: <547861.patch.73b331096b5f@nixpkgs.nixlore.dev>
In-Reply-To: <547861@nixpkgs.nixlore.dev>
References: <547861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547861/commits/73b331096b5f6aeb62825eb2fb63937d774969fa
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update goldmark to 1.7.17, the first patched version.

https://pkg.go.dev/vuln/GO-2026-5320

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)
(cherry picked from commit ffaf4a61127477ba92c7d83e9194710b1a93dfe4)
---
 pkgs/by-name/go/goshs/CVE-2026-5160.patch | 14 ++++++++++++++
 pkgs/by-name/go/goshs/package.nix         |  7 ++++++-
 2 files changed, 20 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/go/goshs/CVE-2026-5160.patch

diff --git a/pkgs/by-name/go/goshs/CVE-2026-5160.patch b/pkgs/by-name/go/goshs/CVE-2026-5160.patch
new file mode 100644
index 000000000000..b2d75c21f5e2
--- /dev/null
+++ b/pkgs/by-name/go/goshs/CVE-2026-5160.patch
@@ -0,0 +1,14 @@
+diff --git a/go.mod b/go.mod
+index fe507b4678693915f275648ff052c2d2d859f4cc..aeb7e04795d9527edd1c4c100a870b38f4de538c 100644
+--- a/go.mod
++++ b/go.mod
+@@ -104 +104 @@ require (
+-	github.com/yuin/goldmark v1.7.13 // indirect
++	github.com/yuin/goldmark v1.7.17 // indirect
+diff --git a/go.sum b/go.sum
+index 1c56fd543ca070281c9c23e83a3387b16cf3dac3..9cc1bcb4a0fac0eb2e366a9b438da16d6cd13428 100644
+--- a/go.sum
++++ b/go.sum
+@@ -217,0 +218,2 @@ github.com/yuin/goldmark v1.7.13/go.mod h1:ip/1k0VRfGynBgxOz0yCqHrbZXhcjxyuS66Br
++github.com/yuin/goldmark v1.7.17 h1:p36OVWwRb246iHxA/U4p8OPEpOTESm4n+g+8t0EE5uA=
++github.com/yuin/goldmark v1.7.17/go.mod h1:ip/1k0VRfGynBgxOz0yCqHrbZXhcjxyuS66Brc7iBKg=
diff --git a/pkgs/by-name/go/goshs/package.nix b/pkgs/by-name/go/goshs/package.nix
index 621c928ce919..75337e167359 100644
--- a/pkgs/by-name/go/goshs/package.nix
+++ b/pkgs/by-name/go/goshs/package.nix
@@ -17,7 +17,12 @@ buildGoModule (finalAttrs: {
     hash = "sha256-mVgBY1QhQ+tDQnfangqylNeCbBJTSJaM0y7vZ95BU3Y=";
   };
 
-  vendorHash = "sha256-lwZ+F/DaP5pYiaihMxFAo1DokKm6itreX7yG1CNCdWM=";
+  vendorHash = "sha256-LLYgb0DIFx97+ZXOlQc4yVdjjiw7ebXx76hADfWnlkw=";
+
+  patches = [
+    # No upstream fix yet; remove when updating to a release that uses goldmark 1.7.17 or later.
+    ./CVE-2026-5160.patch
+  ];
 
   ldflags = [ "-s" ];
 
