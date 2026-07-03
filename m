From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] rustPlatform.fetchCargoVendor: make argument precedence explicit
Date: Fri, 03 Jul 2026 23:20:41 +0000
Message-ID: <538272.patch.758a07fab9d9@nixpkgs.nixlore.dev>
In-Reply-To: <538272@nixpkgs.nixlore.dev>
References: <538272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538272/commits/758a07fab9d9beded16fbfae6a15f6f194019003
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/fetch-cargo-vendor.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/rust/fetch-cargo-vendor.nix b/pkgs/build-support/rust/fetch-cargo-vendor.nix
index 25d0b4a17023..70d178364171 100644
--- a/pkgs/build-support/rust/fetch-cargo-vendor.nix
+++ b/pkgs/build-support/rust/fetch-cargo-vendor.nix
@@ -29,7 +29,8 @@ let
     git-lfs = null;
   };
 
-  removedArgs = [
+  # Arguments not overwritten by `args`
+  priorityArgs = [
     "name"
     "nativeBuildInputs"
   ];
@@ -92,7 +93,8 @@ let
       outputHash = if hash == "" then lib.fakeHash else hash;
       outputHashMode = "recursive";
     }
-    // removeAttrs args removedArgs
+    # Trick to avoid repetitive `{ <attrname> = args.<attrname> or ...; }`
+    // removeAttrs args priorityArgs
   );
 in
 runCommand "${name}-vendor"
