From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] optee-os: ensure multi-output setup hook does not misplace TA_DEV_KIT_DIR
Date: Fri, 25 Jul 2025 22:22:37 +0000
Message-ID: <428461.patch.f4d29d01cd6a@nixpkgs.nixlore.dev>
In-Reply-To: <428461@nixpkgs.nixlore.dev>
References: <428461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428461/commits/f4d29d01cd6aed48f96adb603a3b0ca749b97fe7
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/optee-os/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/misc/optee-os/default.nix b/pkgs/misc/optee-os/default.nix
index e191a254a023..2b3235e7445c 100644
--- a/pkgs/misc/optee-os/default.nix
+++ b/pkgs/misc/optee-os/default.nix
@@ -94,6 +94,15 @@ let
           runHook postInstall
         '';
 
+        # The conventional build system for OPTEE trusted applications accepts
+        # a TA_DEV_KIT_DIR parameter, which expects all artifacts (headers and
+        # libraries) to exist in that directory. We populate a "devkit" Nix
+        # output for this purpose, but we must also tell the multiple-output
+        # setup hook to not move our artifacts after we populate this
+        # directory.
+        outputDev = "devkit";
+        outputLib = "devkit";
+
         meta =
 
           {
