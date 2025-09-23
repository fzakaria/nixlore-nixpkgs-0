From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] docker: use `versionCheckHook`
Date: Tue, 23 Sep 2025 13:53:08 +0000
Message-ID: <445546.patch.955575c03a47@nixpkgs.nixlore.dev>
In-Reply-To: <445546@nixpkgs.nixlore.dev>
References: <445546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445546/commits/955575c03a476da928ce445ae65c2f6a08beee95
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 07fa89c243cbca9633d56345714ae37a9b24c3fd)
---
 pkgs/applications/virtualization/docker/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
index 1fcc95b2e899..967cd36f1dd7 100644
--- a/pkgs/applications/virtualization/docker/default.nix
+++ b/pkgs/applications/virtualization/docker/default.nix
@@ -62,6 +62,7 @@ rec {
       withSeccomp ? stdenv.hostPlatform.isLinux,
       libseccomp,
       knownVulnerabilities ? [ ],
+      versionCheckHook,
     }:
     let
       docker-meta = {
@@ -343,6 +344,10 @@ rec {
           runHook postInstall
         '';
 
+        doInstallCheck = true;
+        nativeInstallCheckInputs = [ versionCheckHook ];
+        versionCheckProgramArg = "--version";
+
         passthru = {
           # Exposed for tarsum build on non-linux systems (build-support/docker/default.nix)
           inherit moby-src;
