From: "Alois Wohlschlager" <alois1@gmx-topmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lixPackageSets.*.lix: unbreak cross builds by disabling install checks
Date: Mon, 05 Jan 2026 20:27:23 +0000
Message-ID: <477270.patch.d36c166975c1@nixpkgs.nixlore.dev>
In-Reply-To: <477270@nixpkgs.nixlore.dev>
References: <477270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477270/commits/d36c166975c1d7b00df1f8064fc6dc919713f013
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to an issue [1] in the Python splices uncovered by the setuptools-rust
cross compilation fix [2], some dependencies will otherwise fail to build.
Unfortunately this actually means losing the tests when the build platform
can execute host binaries (such as in `pkgsStatic`), but there's not a lot
one can do about this without fixing the Python splicing.

[1] https://github.com/NixOS/nixpkgs/issues/476822
[2] https://github.com/NixOS/nixpkgs/pull/467817

(cherry picked from commit aba5e58b7dec581910410b8a3a3c3282e038aa1c)
---
 pkgs/tools/package-management/lix/common-lix.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/lix/common-lix.nix b/pkgs/tools/package-management/lix/common-lix.nix
index 5143ab284ead..38c112a005e2 100644
--- a/pkgs/tools/package-management/lix/common-lix.nix
+++ b/pkgs/tools/package-management/lix/common-lix.nix
@@ -346,7 +346,8 @@ stdenv.mkDerivation (finalAttrs: {
     rapidcheck
   ];
 
-  doInstallCheck = true;
+  # Python splices are broken (https://github.com/NixOS/nixpkgs/issues/476822), causing build failure in `buildPackages.python3Packages.bcrypt`.
+  doInstallCheck = stdenv.buildPlatform == stdenv.hostPlatform;
   mesonInstallCheckFlags = [
     "--suite=installcheck"
     "--print-errorlogs"
