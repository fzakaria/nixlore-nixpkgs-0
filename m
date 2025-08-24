From: "jacobmichels" <jacob.michels2025@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-generate: 0.22.1 -> 0.23.5
Date: Sun, 24 Aug 2025 15:19:59 +0000
Message-ID: <436502.patch.64c6f95374a2@nixpkgs.nixlore.dev>
In-Reply-To: <436502@nixpkgs.nixlore.dev>
References: <436502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436502/commits/64c6f95374a2d4bcc1237bf5e98d20680a0dee7f
X-GitHub-Login: jacobmichels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-generate/package.nix | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-generate/package.nix b/pkgs/by-name/ca/cargo-generate/package.nix
index 990ae21beb87..0661489df8d1 100644
--- a/pkgs/by-name/ca/cargo-generate/package.nix
+++ b/pkgs/by-name/ca/cargo-generate/package.nix
@@ -12,24 +12,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "cargo-generate";
-  version = "0.22.1";
+  version = "0.23.5";
 
   src = fetchFromGitHub {
     owner = "cargo-generate";
     repo = "cargo-generate";
     rev = "v${version}";
-    sha256 = "sha256-iOZCSd6jF1OF7ScjpsMlvMjsFHyg6QJJ6qk0OxrARho=";
+    sha256 = "sha256-h6WsTXPlJYoMZ6QDR99LQr5uV0ij8NC02ZEVhg/U+qc=";
   };
 
-  cargoPatches = [
-    (fetchpatch {
-      name = "git2-version.patch";
-      url = "https://github.com/cargo-generate/cargo-generate/commit/be2237177ee7ae996e2991189b07a5d211cd0d01.patch";
-      hash = "sha256-F/o1EeDBfRhIB8atpOHoc6ZnUFCyD1QkCERv4m/YeWE=";
-    })
-  ];
-
-  cargoHash = "sha256-5cfROJQWIhQNMbDhaCs2bfv4I3KDWcXBsmbbbDQ331s=";
+  cargoHash = "sha256-pZm7bsMIOQF/wSwFH5kFXN5mG/H1cKz5hyM2DeNmUQ8=";
 
   nativeBuildInputs = [ pkg-config ];
 
@@ -62,6 +54,8 @@ rustPlatform.buildRustPackage rec {
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     "--skip=git::utils::should_canonicalize"
+    # The following skip can be removed once this issue is resolved: https://github.com/cargo-generate/cargo-generate/issues/1541
+    "--skip=hooks_and_rhai::it_fails_when_a_system_command_returns_non_zero_exit_code"
   ];
 
   env = {
