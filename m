From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fx: skip flaky test on x86_64-darwin
Date: Wed, 18 Mar 2026 19:58:51 +0000
Message-ID: <501126.patch.ab9e6f4354db@nixpkgs.nixlore.dev>
In-Reply-To: <501126@nixpkgs.nixlore.dev>
References: <501126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501126/commits/ab9e6f4354db8c37b0666483bc37eb4e9f27222e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit 4c2dd4e339f0e7a2daaeb721d438b73e9e26ccc0)
---
 pkgs/by-name/fx/fx/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/fx/fx/package.nix b/pkgs/by-name/fx/fx/package.nix
index 9639ef699484..d372fe7abb62 100644
--- a/pkgs/by-name/fx/fx/package.nix
+++ b/pkgs/by-name/fx/fx/package.nix
@@ -32,6 +32,11 @@ buildGoModule (finalAttrs: {
       --zsh <($out/bin/fx --comp zsh)
   '';
 
+  checkFlags = lib.optionals (stdenv.hostPlatform.system == "x86_64-darwin") [
+    # flaky only on x86_64 darwin, https://hydra.nixos.org/build/319903711
+    "-skip=^TestSearchCaching"
+  ];
+
   nativeInstallCheckInputs = [
     versionCheckHook
     writableTmpDirAsHomeHook
