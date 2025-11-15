From: "Thomas Zahner" <thomas.zahner@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yutto: fix build by removing version of uv_build
Date: Sat, 15 Nov 2025 11:34:18 +0000
Message-ID: <461886.patch.590a3a7640fa@nixpkgs.nixlore.dev>
In-Reply-To: <461886@nixpkgs.nixlore.dev>
References: <461886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461886/commits/590a3a7640fa60e2401e80c18efe10e1c62588f8
X-GitHub-Login: thomas-zahner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jeremy Stucki <dev@jeremystucki.ch>
---
 pkgs/by-name/yu/yutto/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/yu/yutto/package.nix b/pkgs/by-name/yu/yutto/package.nix
index b91da1019880..83a1b5c49c24 100644
--- a/pkgs/by-name/yu/yutto/package.nix
+++ b/pkgs/by-name/yu/yutto/package.nix
@@ -38,6 +38,10 @@ python3Packages.buildPythonApplication rec {
     makeWrapperArgs+=(--prefix PATH : ${lib.makeBinPath [ ffmpeg ]})
   '';
 
+  postPatch = ''
+    sed -ie 's/requires = \["uv_build[^"]*"]/requires = ["uv_build"]/' pyproject.toml
+  '';
+
   pythonImportsCheck = [ "yutto" ];
 
   meta = with lib; {
