From: "n0099" <git@n0099.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtpms: fix building with `-march=x86-64-v4`
Date: Wed, 10 Jun 2026 18:31:07 +0000
Message-ID: <530463.patch.176cf4560ced@nixpkgs.nixlore.dev>
In-Reply-To: <530463@nixpkgs.nixlore.dev>
References: <530463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530463/commits/176cf4560ced41bc184b3ac029641548fae9fb86
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix #528643
https://github.com/stefanberger/libtpms/pull/588

Co-Authored-By: Arthur Gautier <arthur.gautier@arista.com>
Not-cherry-picked-because: vendoring patch is required as `26.05` using tag `v0.10.2` as src, and the file being patched has been moved during `v0.10.2` and the PR's base: https://github.com/NixOS/nixpkgs/issues/528643#issuecomment-4666881282
---
 .../li/libtpms/0001-fix-march-x86-64-v4.patch   | 17 +++++++++++++++++
 pkgs/by-name/li/libtpms/package.nix             |  2 ++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/by-name/li/libtpms/0001-fix-march-x86-64-v4.patch

diff --git a/pkgs/by-name/li/libtpms/0001-fix-march-x86-64-v4.patch b/pkgs/by-name/li/libtpms/0001-fix-march-x86-64-v4.patch
new file mode 100644
index 000000000000..7feb37e0c417
--- /dev/null
+++ b/pkgs/by-name/li/libtpms/0001-fix-march-x86-64-v4.patch
@@ -0,0 +1,17 @@
+https://github.com/stefanberger/libtpms/pull/588
+
+diff --git a/src/tpm2/AlgorithmTests.c b/src/tpm2/AlgorithmTests.c
+index eca917d0..8cbc749b 100644
+--- a/src/tpm2/AlgorithmTests.c
++++ b/src/tpm2/AlgorithmTests.c
+@@ -197,8 +197,8 @@ TestSMAC(
+ //*** MakeIv()
+ // Internal function to make the appropriate IV depending on the mode.
+ static UINT32 MakeIv(TPM_ALG_ID mode,  // IN: symmetric mode
+-		     UINT32     size,  // IN: block size of the algorithm
+-		     BYTE*      iv     // OUT: IV to fill in
++		     UINT32             size,  // IN: block size of the algorithm
++		     volatile BYTE*     iv     // OUT: IV to fill in; 'volatile' for gcc15
+ 		     )
+ {
+     BYTE i;
diff --git a/pkgs/by-name/li/libtpms/package.nix b/pkgs/by-name/li/libtpms/package.nix
index f658b8d23f6c..b793bb798f54 100644
--- a/pkgs/by-name/li/libtpms/package.nix
+++ b/pkgs/by-name/li/libtpms/package.nix
@@ -19,6 +19,8 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-UhEpq5f/FT5DmtzQBe/Si414mOq+D4glikgRNK60GKQ=";
   };
 
+  patches = [ ./0001-fix-march-x86-64-v4.patch ];
+
   hardeningDisable = [ "strictflexarrays3" ];
 
   nativeBuildInputs = [
