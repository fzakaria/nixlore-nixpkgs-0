From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] zarr: reenable bulk updates
Date: Fri, 20 Feb 2026 14:07:32 +0000
Message-ID: <492477.patch.b19f4100e3e8@nixpkgs.nixlore.dev>
In-Reply-To: <492477@nixpkgs.nixlore.dev>
References: <492477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492477/commits/b19f4100e3e8040c6b6911cf76649c65dac67187
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure exactly how bulk updates got disabled after
https://github.com/NixOS/nixpkgs/pull/380002 and
https://github.com/NixOS/nixpkgs/pull/373248
---
 pkgs/development/python-modules/zarr/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/zarr/default.nix b/pkgs/development/python-modules/zarr/default.nix
index 755d64cc780d..3031229cc769 100644
--- a/pkgs/development/python-modules/zarr/default.nix
+++ b/pkgs/development/python-modules/zarr/default.nix
@@ -61,9 +61,6 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "zarr" ];
 
-  # FIXME remove once zarr's reverse dependencies support v3
-  passthru.skipBulkUpdate = true;
-
   meta = {
     description = "Implementation of chunked, compressed, N-dimensional arrays for Python";
     homepage = "https://github.com/zarr-developers/zarr";
