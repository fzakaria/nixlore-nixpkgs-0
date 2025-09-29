From: "waestm" <github-waestm@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvscode-server: Add support for use with pkgs.vscode-with-extensions
Date: Mon, 29 Sep 2025 20:23:51 +0000
Message-ID: <447293.patch.a7a8da9df3e9@nixpkgs.nixlore.dev>
In-Reply-To: <447293@nixpkgs.nixlore.dev>
References: <447293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447293/commits/a7a8da9df3e96a34856a9874d6d679ef88abc98d
X-GitHub-Login: waestm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vscode-with-extensions can use any vscode; currently vscode and vscodium are supported. This requires the vscode nix expression to declare executableName and longName. Adding these to openvscode-server should be all that s needed for compatability with this.
---
 pkgs/by-name/op/openvscode-server/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/op/openvscode-server/package.nix b/pkgs/by-name/op/openvscode-server/package.nix
index ab5bb984538a..19f9ab16909f 100644
--- a/pkgs/by-name/op/openvscode-server/package.nix
+++ b/pkgs/by-name/op/openvscode-server/package.nix
@@ -38,6 +38,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "openvscode-server";
   version = "1.103.1";
 
+  executableName = "openvscode-server";
+  longName = "OpenVSCode Server";
+
   src = fetchFromGitHub {
     owner = "gitpod-io";
     repo = "openvscode-server";
