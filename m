From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghgrab: allow local networking on darwin
Date: Fri, 30 Oct 2026 11:29:09 +0000
Message-ID: <580941.patch.b82b889c92b8@nixpkgs.nixlore.dev>
In-Reply-To: <580941@nixpkgs.nixlore.dev>
References: <580941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580941/commits/b82b889c92b8473bda04d58fe10e2e49a1a2da47
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/gh/ghgrab/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gh/ghgrab/package.nix b/pkgs/by-name/gh/ghgrab/package.nix
index c45cb7741d7d..54309fd296f7 100644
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
