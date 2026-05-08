From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] raspa: fix build with gcc 15
Date: Fri, 08 May 2026 10:04:47 +0000
Message-ID: <518001.patch.250534797c38@nixpkgs.nixlore.dev>
In-Reply-To: <518001@nixpkgs.nixlore.dev>
References: <518001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518001/commits/250534797c3887e7637c730c5b0e466588ed7b49
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/raspa/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ra/raspa/package.nix b/pkgs/by-name/ra/raspa/package.nix
index e8589739f396..be044efb051b 100644
--- a/pkgs/by-name/ra/raspa/package.nix
+++ b/pkgs/by-name/ra/raspa/package.nix
@@ -33,6 +33,9 @@ stdenv.mkDerivation (finalAttrs: {
     openblas
   ];
 
+  # K&R `T func()` declarations whose definitions take real args
+  env.CFLAGS = "-std=gnu17";
+
   # Prepare for the Python binding packaging.
   strictDeps = true;
 
