From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kafka-delta-ingest: use system zstd
Date: Sun, 08 Nov 2026 12:10:34 +0000
Message-ID: <584919.patch.2dbbda597d77@nixpkgs.nixlore.dev>
In-Reply-To: <584919@nixpkgs.nixlore.dev>
References: <584919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584919/commits/2dbbda597d77bf4741199bc8233ebc2a34127b14
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/ka/kafka-delta-ingest/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ka/kafka-delta-ingest/package.nix b/pkgs/by-name/ka/kafka-delta-ingest/package.nix
index 9a397afcf8dc..10358309fbcd 100644
--- a/pkgs/by-name/ka/kafka-delta-ingest/package.nix
+++ b/pkgs/by-name/ka/kafka-delta-ingest/package.nix
@@ -7,6 +7,7 @@
   openssl,
   perl,
   rdkafka,
+  zstd,
   # these are features in the cargo, where one may be disabled to reduce the final size
   enableS3 ? true,
   enableAzure ? true,
@@ -38,6 +39,7 @@ rustPlatform.buildRustPackage {
   buildInputs = [
     openssl
     rdkafka
+    zstd
   ];
 
   # #![deny(warnings)] breaks the build when newer rustc emits new lints.
