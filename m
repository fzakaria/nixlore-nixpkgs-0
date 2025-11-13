From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] prometheus-alertmanager: Add versionCheckHook
Date: Thu, 13 Nov 2025 18:14:47 +0000
Message-ID: <461323.patch.9b1b9887f5ed@nixpkgs.nixlore.dev>
In-Reply-To: <461323@nixpkgs.nixlore.dev>
References: <461323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461323/commits/9b1b9887f5ed7fd9ffe6af0056be582faf9a7dc2
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-alertmanager/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/pr/prometheus-alertmanager/package.nix b/pkgs/by-name/pr/prometheus-alertmanager/package.nix
index 651706399c79..297ccdaf93b3 100644
--- a/pkgs/by-name/pr/prometheus-alertmanager/package.nix
+++ b/pkgs/by-name/pr/prometheus-alertmanager/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   installShellFiles,
   nixosTests,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
@@ -49,11 +50,17 @@ buildGoModule (finalAttrs: {
 
   passthru.tests = { inherit (nixosTests.prometheus) alertmanager; };
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
   meta = with lib; {
     description = "Alert dispatcher for the Prometheus monitoring system";
     homepage = "https://github.com/prometheus/alertmanager";
     changelog = "https://github.com/prometheus/alertmanager/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = licenses.asl20;
+    mainProgram = "alertmanager";
     maintainers = with maintainers; [
       benley
       fpletz
