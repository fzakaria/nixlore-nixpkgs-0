From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openlinkhub: patch for lspci
Date: Thu, 02 Oct 2025 11:34:17 +0000
Message-ID: <447973.patch.fbb1b432aea4@nixpkgs.nixlore.dev>
In-Reply-To: <447973@nixpkgs.nixlore.dev>
References: <447973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447973/commits/fbb1b432aea4cf7ac9d536d20cb8f511e11b634d
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openlinkhub/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openlinkhub/package.nix b/pkgs/by-name/op/openlinkhub/package.nix
index 14d34a77043a..30ccdcc8d726 100644
--- a/pkgs/by-name/op/openlinkhub/package.nix
+++ b/pkgs/by-name/op/openlinkhub/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   udev,
   nix-update-script,
-  versionCheckHook,
+  pciutils,
 }:
 
 buildGoModule rec {
@@ -18,6 +18,11 @@ buildGoModule rec {
     hash = "sha256-mLMZCnPco3UV6QkogTT/1GOgCvXuwtgpwFS7oT4Sghc=";
   };
 
+  postPatch = ''
+    substituteInPlace src/systeminfo/systeminfo.go \
+      --replace-fail '"lspci"' '"${lib.getExe' pciutils "lspci"}"'
+  '';
+
   proxyVendor = true;
 
   vendorHash = "sha256-xpIaQzl2jrWRIUe/1woODKLlwxQrdlCLkIk0qmWs7m0=";
