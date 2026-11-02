From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghgrab: allow local networking on darwin
Date: Mon, 02 Nov 2026 17:04:47 +0000
Message-ID: <582318.patch.82894776489d@nixpkgs.nixlore.dev>
In-Reply-To: <582318@nixpkgs.nixlore.dev>
References: <582318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582318/commits/82894776489d1875a169f6f7ffa99ad40c2d548a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit b82b889c92b8473bda04d58fe10e2e49a1a2da47)
---
 pkgs/by-name/gh/ghgrab/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gh/ghgrab/package.nix b/pkgs/by-name/gh/ghgrab/package.nix
index e96979e8d6f4..8142b2de0733 100644
--- a/pkgs/by-name/gh/ghgrab/package.nix
+++ b/pkgs/by-name/gh/ghgrab/package.nix
@@ -23,6 +23,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   versionCheckProgramArg = "--version";
   nativeInstallCheckInputs = [ versionCheckHook ];
 
+  # tests/github_fetch_test.rs binds to 127.0.0.1
+  __darwinAllowLocalNetworking = true;
+
   checkFlags = [
     # sends request to a github.com url
     "--skip=test_mcp_repo_info_on_actual_repo"
