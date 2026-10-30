From: "Omer Faruk Oruc" <omerfarukoruc35@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deskflow: run the unit tests one at a time
Date: Fri, 30 Oct 2026 19:27:12 +0000
Message-ID: <581097.patch.dc4b271732b7@nixpkgs.nixlore.dev>
In-Reply-To: <581097@nixpkgs.nixlore.dev>
References: <581097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581097/commits/dc4b271732b70798497d47749956dce1de3db2c3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4ef6637e0d700ccfbfad2bf3cee648a882320833)
---
 pkgs/by-name/de/deskflow/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/de/deskflow/package.nix b/pkgs/by-name/de/deskflow/package.nix
index a68bcfe8c895..0ec0cce76c0e 100644
--- a/pkgs/by-name/de/deskflow/package.nix
+++ b/pkgs/by-name/de/deskflow/package.nix
@@ -113,6 +113,8 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   doCheck = true;
+  # LoggerTests and ComputerTests share tmp/test/Deskflow.conf: https://github.com/deskflow/deskflow/issues/10352
+  enableParallelChecking = false;
 
   nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
