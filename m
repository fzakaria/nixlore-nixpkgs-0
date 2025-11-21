From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tofu-ls: generate schemes in preBuild
Date: Fri, 21 Nov 2025 11:25:47 +0000
Message-ID: <463723.patch.57c530e41b0a@nixpkgs.nixlore.dev>
In-Reply-To: <463723@nixpkgs.nixlore.dev>
References: <463723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463723/commits/57c530e41b0add18e5151e20c0fc3eb310b8bec5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/opentofu/tofu-ls/issues/129#issuecomment-3457512823
---
 pkgs/by-name/to/tofu-ls/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/to/tofu-ls/package.nix b/pkgs/by-name/to/tofu-ls/package.nix
index f70f4b693e15..bacdc7384def 100644
--- a/pkgs/by-name/to/tofu-ls/package.nix
+++ b/pkgs/by-name/to/tofu-ls/package.nix
@@ -23,6 +23,12 @@ buildGoModule (finalAttrs: {
     "-s"
   ];
 
+  # Generate schema
+  # https://github.com/opentofu/tofu-ls/issues/129#issuecomment-3457512823
+  preBuild = ''
+    go generate .
+  '';
+
   checkFlags =
     let
       skippedTests = [
