From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] warp-plus: drop
Date: Thu, 28 Aug 2025 08:00:31 +0000
Message-ID: <437829.patch.d5ec54103354@nixpkgs.nixlore.dev>
In-Reply-To: <437829@nixpkgs.nixlore.dev>
References: <437829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437829/commits/d5ec541033548feb5606a63b916db47b9060555d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package has no maintainer and is corrupted.
---
 pkgs/by-name/wa/warp-plus/package.nix | 56 ---------------------------
 pkgs/top-level/aliases.nix            |  1 +
 2 files changed, 1 insertion(+), 56 deletions(-)
 delete mode 100644 pkgs/by-name/wa/warp-plus/package.nix

diff --git a/pkgs/by-name/wa/warp-plus/package.nix b/pkgs/by-name/wa/warp-plus/package.nix
deleted file mode 100644
index 0bd38a45d10a..000000000000
--- a/pkgs/by-name/wa/warp-plus/package.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-
-  nix-update-script,
-  testers,
-  warp-plus,
-}:
-
-buildGoModule rec {
-  pname = "warp-plus";
-  version = "1.2.6";
-
-  src = fetchFromGitHub {
-    owner = "bepass-org";
-    repo = "warp-plus";
-    rev = "v${version}";
-    hash = "sha256-Zi428QI0DBIPEywXPi0TwDQWJuQyQcB6N5nqtYkkpHk=";
-  };
-
-  vendorHash = "sha256-cCMbda2dVZypGqy9zoh0D3lVHWw/HNbCaSe0Nj5wL6s=";
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X main.version=${version}"
-  ];
-
-  checkFlags =
-    let
-      # Skip tests that require network access
-      skippedTests = [
-        "TestConcurrencySafety"
-        "TestNoiseHandshake"
-        "TestTwoDevicePing"
-      ];
-    in
-    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
-
-  passthru = {
-    updateScript = nix-update-script { };
-    tests.version = testers.testVersion { package = warp-plus; };
-  };
-
-  meta = {
-    description = "Warp + Psiphon, an anti censorship utility for Iran";
-    homepage = "https://github.com/bepass-org/warp-plus";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ];
-    mainProgram = "warp-plus";
-    # Doesn't work with Go toolchain >1.22, runtime error:
-    # 'panic: tls.ConnectionState doesn't match'
-    broken = true;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 58e7cf890438..6ab6b06b81b3 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2416,6 +2416,7 @@ mapAliases {
   wakatime = wakatime-cli; # 2024-05-30
   wal_e = throw "wal_e was removed as it is unmaintained upstream and depends on the removed boto package; upstream recommends using wal-g or pgbackrest"; # Added 2024-09-22
   wapp = tclPackages.wapp; # Added 2024-10-02
+  warp-plus = throw "'warp-plus' has been removed, as it was broken and unmaintained"; # added 2025-08-28
   wavebox = throw "'wavebox' has been removed due to lack of maintenance in nixpkgs"; # Added 2025-06-24
   wasm-bindgen-cli = wasm-bindgen-cli_0_2_100;
   watershot = throw "'watershot' has been removed as it is unmaintained upstream and no longer works"; # Added 2025-06-01
