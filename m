From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] arrow-cpp: disable broken test on x86_64-darwin
Date: Sun, 08 Feb 2026 21:46:20 +0000
Message-ID: <488500.patch.3f68c9cfb1b8@nixpkgs.nixlore.dev>
In-Reply-To: <488500@nixpkgs.nixlore.dev>
References: <488500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488500/commits/3f68c9cfb1b8d00febfb4b1fa51cdc01c8213c83
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arrow-cpp/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ar/arrow-cpp/package.nix b/pkgs/by-name/ar/arrow-cpp/package.nix
index 64ac4b96483d..30876ddfce4a 100644
--- a/pkgs/by-name/ar/arrow-cpp/package.nix
+++ b/pkgs/by-name/ar/arrow-cpp/package.nix
@@ -304,6 +304,10 @@ stdenv.mkDerivation (finalAttrs: {
         # Failing with "run-test.sh: line 88: 63682 Abort trap: 6"
         "arrow-flight-internals-test"
         "arrow-flight-sql-test"
+      ]
+      ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
+        # https://github.com/apache/arrow/issues/41505
+        "TestAzuriteGeneric.Empty"
       ];
     in
     ''
