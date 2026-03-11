From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixpkgs-plugin-update: disable updateScript passthru
Date: Wed, 11 Mar 2026 21:42:38 +0000
Message-ID: <499041.patch.3d3db7c878f0@nixpkgs.nixlore.dev>
In-Reply-To: <499041@nixpkgs.nixlore.dev>
References: <499041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499041/commits/3d3db7c878f0b7fd9f0851dadf16f883375f87af
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Causes error when running maintainer scripts for updating for a specific
maintainer.

"/nix/store/w35a8nwnl6vbrs7xf072iz4h0bzd9lrs-nix-update-1.14.0/lib/python3.13/site-packages/nix_update/update.py",
line 78, in fetch_new_version
    raise UpdateError(msg)
nix_update.errors.UpdateError: Could not find a url in the derivations
src attribute

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 .../python-modules/nixpkgs-plugin-update/default.nix           | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/nixpkgs-plugin-update/default.nix b/pkgs/development/python-modules/nixpkgs-plugin-update/default.nix
index 749a44d8fbad..25ab6fda5681 100644
--- a/pkgs/development/python-modules/nixpkgs-plugin-update/default.nix
+++ b/pkgs/development/python-modules/nixpkgs-plugin-update/default.nix
@@ -32,6 +32,9 @@ buildPythonPackage {
     mypy
   '';
 
+  # NOTE: Causes "Could not find a url in the derivations src attribute" crash in maintainer scripts
+  passthru.updateScript = null;
+
   meta = {
     description = "Library for updating plugin collections in Nixpkgs";
     license = lib.licenses.mit;
