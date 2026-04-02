From: "VZstless" <i@vzstless.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stoolap: 0.3.7 -> 0.4.0, add update script
Date: Thu, 02 Apr 2026 02:54:36 +0000
Message-ID: <505891.patch.2b2609b833b9@nixpkgs.nixlore.dev>
In-Reply-To: <505891@nixpkgs.nixlore.dev>
References: <505891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505891/commits/2b2609b833b95b9b3c6654023596495f4d0eb1b5
X-GitHub-Login: VZstless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stoolap/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stoolap/package.nix b/pkgs/by-name/st/stoolap/package.nix
index 06ebd037c37b..a147cc1f76b7 100644
--- a/pkgs/by-name/st/stoolap/package.nix
+++ b/pkgs/by-name/st/stoolap/package.nix
@@ -3,26 +3,29 @@
   rustPlatform,
   fetchFromGitHub,
   stdenv,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stoolap";
-  version = "0.3.7";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "stoolap";
     repo = "stoolap";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NfGs9TDyX+8hC2bCGJL0AWFd3C1joowT061vea5hxx0=";
+    hash = "sha256-TE16vsLzhwmqZRZrmWx8ikv2HJbB4sAXaKSPPNsMeLw=";
   };
 
-  cargoHash = "sha256-tzgxffwXd331Sz1xftXNBowqud29pKvbw+Epv01xOiQ=";
+  cargoHash = "sha256-ZWu1uu607n3wl3k7xcpS7cHbX7mifAX9gvo8KQmCB/E=";
 
   # On aarch64-darwin, dev target needs to set panic strategy to abort
   # However this must be set while the flag `-Zpanic_abort_tests` is also set,
   # which could only be done in Rust nightly toolchain.
   doCheck = !(with stdenv.hostPlatform; isDarwin && isAarch64);
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Modern Embedded SQL Database written in Rust";
     homepage = "https://stoolap.io/";
