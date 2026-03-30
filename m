From: "Andoni A." <14891798+andoniaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prowler: add updateScript
Date: Mon, 30 Mar 2026 13:29:19 +0000
Message-ID: <504995.patch.22543a6da8b6@nixpkgs.nixlore.dev>
In-Reply-To: <504995@nixpkgs.nixlore.dev>
References: <504995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504995/commits/22543a6da8b678ed2ca1c3a2a8976838da51647a
X-GitHub-Login: andoniaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `passthru.updateScript = nix-update-script { }` so r-ryantm has a
nix-update-based path for future version bumps.
---
 pkgs/by-name/pr/prowler/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pr/prowler/package.nix b/pkgs/by-name/pr/prowler/package.nix
index 62d830637df0..8e082d535893 100644
--- a/pkgs/by-name/pr/prowler/package.nix
+++ b/pkgs/by-name/pr/prowler/package.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromGitHub,
   kingfisher,
+  nix-update-script,
   python3Packages,
 }:
 
@@ -132,6 +133,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonImportsCheck = [ "prowler" ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Security tool to perform Cloud Security best practices assessments";
     homepage = "https://github.com/prowler-cloud/prowler";
