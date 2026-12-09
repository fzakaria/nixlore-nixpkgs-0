From: "Jonas Franke" <info@jonasfranke.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] jinja2-cli: add update script
Date: Wed, 09 Dec 2026 12:10:23 +0000
Message-ID: <599798.patch.9bb0f098cd19@nixpkgs.nixlore.dev>
In-Reply-To: <599798@nixpkgs.nixlore.dev>
References: <599798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599798/commits/9bb0f098cd19ae893dbe6a8eb617965698517eaf
X-GitHub-Login: JonasFranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ji/jinja2-cli/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ji/jinja2-cli/package.nix b/pkgs/by-name/ji/jinja2-cli/package.nix
index 4272e7e6ccc3..88b8e63d37d6 100644
--- a/pkgs/by-name/ji/jinja2-cli/package.nix
+++ b/pkgs/by-name/ji/jinja2-cli/package.nix
@@ -2,6 +2,7 @@
   lib,
   python3Packages,
   fetchFromGitHub,
+  nix-update-script,
   extras ? [
     "hjson"
     "json5"
@@ -54,6 +55,8 @@ python3Packages.buildPythonApplication rec {
     yaml = [ pyyaml ];
   };
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "CLI for Jinja2";
     homepage = "https://github.com/mattrobenolt/jinja2-cli";
