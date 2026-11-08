From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] npb: use system sqlite and zstd
Date: Sun, 08 Nov 2026 00:32:07 +0000
Message-ID: <584771.patch.df1e7c8788a3@nixpkgs.nixlore.dev>
In-Reply-To: <584771@nixpkgs.nixlore.dev>
References: <584771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584771/commits/df1e7c8788a3e1e18a928b68374085265f366e33
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/np/npb/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/np/npb/package.nix b/pkgs/by-name/np/npb/package.nix
index 1521220beb35..2e621358ea4d 100644
--- a/pkgs/by-name/np/npb/package.nix
+++ b/pkgs/by-name/np/npb/package.nix
@@ -4,6 +4,9 @@
   rustPlatform,
   fetchFromGitHub,
   installShellFiles,
+  pkg-config,
+  zstd,
+  sqlite,
   git,
   nix-eval-jobs,
   nix-output-monitor,
@@ -37,7 +40,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-AQ3EqL3NyikwW5ck8xhI7UV3arOZUEjmXFmkkT6WUGA=";
 
-  nativeBuildInputs = lib.optional buildCanExecuteHost installShellFiles;
+  nativeBuildInputs = [ pkg-config ] ++ lib.optional buildCanExecuteHost installShellFiles;
+
+  buildInputs = [
+    sqlite
+    zstd
+  ];
 
   env = {
     GIT_BIN = lib.getExe git;
