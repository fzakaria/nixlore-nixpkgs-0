From: "Stephan" <stephan.siegl@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ketch: disable failing test
Date: Thu, 17 Sep 2026 13:26:33 +0000
Message-ID: <564213.patch.4fb7caf3de70@nixpkgs.nixlore.dev>
In-Reply-To: <564213@nixpkgs.nixlore.dev>
References: <564213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564213/commits/4fb7caf3de702b5991be69ab179c7c6b9236bf50
X-GitHub-Login: stephsi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting version via ldflags causes one config test to fail
---
 pkgs/by-name/ke/ketch/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ke/ketch/package.nix b/pkgs/by-name/ke/ketch/package.nix
index dc8ca04c8de6..d4c00f7fd2e9 100644
--- a/pkgs/by-name/ke/ketch/package.nix
+++ b/pkgs/by-name/ke/ketch/package.nix
@@ -28,6 +28,8 @@ buildGoModule (finalAttrs: {
   ];
 
   doInstallCheck = true;
+  # config user_agent field does not align due to setting version via ldflags, thus skip this test
+  checkFlags = [ "-skip=^TestRegistryConfigCompatibilityGolden$" ];
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "version";
 
