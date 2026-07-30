From: "wrvsrx" <wrvsrx@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torchaudio: skip metadata check for gpuCheck
Date: Thu, 30 Jul 2026 07:18:02 +0000
Message-ID: <547327.patch.c911f3c1c71f@nixpkgs.nixlore.dev>
In-Reply-To: <547327@nixpkgs.nixlore.dev>
References: <547327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547327/commits/c911f3c1c71f757b3f5b9499157b2647f7867007
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torchaudio/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/torchaudio/default.nix b/pkgs/development/python-modules/torchaudio/default.nix
index 0db400402f72..34595c98d830 100644
--- a/pkgs/development/python-modules/torchaudio/default.nix
+++ b/pkgs/development/python-modules/torchaudio/default.nix
@@ -154,6 +154,8 @@ buildPythonPackage.override { inherit (torch) stdenv; } (finalAttrs: {
 
   passthru.gpuCheck = torchaudio.overridePythonAttrs (old: {
     pname = "${finalAttrs.pname}-gpuCheck";
+    # This is only a test derivation; its metadata still identifies the package as "torchaudio".
+    dontCheckPythonMetadata = true;
     requiredSystemFeatures = [ "cuda" ];
 
     env = (old.env or { }) // {
