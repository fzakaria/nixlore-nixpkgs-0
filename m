From: "MithicSpirit" <rpc01234@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autotrash: reintroduce checking with pytest
Date: Mon, 25 Aug 2025 13:36:22 +0000
Message-ID: <436785.patch.5e1d078877e9@nixpkgs.nixlore.dev>
In-Reply-To: <436785@nixpkgs.nixlore.dev>
References: <436785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436785/commits/5e1d078877e93071d274dafd5c26c4778081a1f9
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts regression from 4469fd60bff0f02ee40abc5906fe0519b3598ae7.
---
 pkgs/by-name/au/autotrash/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/au/autotrash/package.nix b/pkgs/by-name/au/autotrash/package.nix
index 8acc2bfc3325..1314d03f6eaa 100644
--- a/pkgs/by-name/au/autotrash/package.nix
+++ b/pkgs/by-name/au/autotrash/package.nix
@@ -35,6 +35,7 @@ python3Packages.buildPythonPackage rec {
   postInstall = "installManPage doc/autotrash.1";
 
   pythonImportsCheck = [ "autotrash" ];
+  nativeCheckInputs = [ python3Packages.pytestCheckHook ];
 
   meta = {
     description = "Tool to automatically purge old trashed files";
