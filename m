From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] release.nix: rename `unstable` to `tested`
Date: Thu, 15 Oct 2026 11:34:46 +0000
Message-ID: <574420.patch.952de00e3372@nixpkgs.nixlore.dev>
In-Reply-To: <574420@nixpkgs.nixlore.dev>
References: <574420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574420/commits/952de00e33728b11d90ad82a94c06d8aed1d4b68
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`unstable` is an ambiguous name, let's use a more descriptive name for what this actually is
---
 pkgs/top-level/release.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index 17fd28c886f3..30d492d4099d 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -107,7 +107,7 @@ let
     manual = pkgs.nixpkgs-manual.override { inherit nixpkgs; };
     metrics = import ./metrics.nix { inherit pkgs nixpkgs; };
 
-    unstable = pkgs.releaseTools.aggregate {
+    tested = pkgs.releaseTools.aggregate {
       name = "nixpkgs-${jobs.tarball.version}";
       meta.description = "Release-critical builds for the Nixpkgs unstable channel";
       constituents = [
