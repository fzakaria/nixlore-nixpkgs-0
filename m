From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kafka-delta-ingest: cap lints to warn to fix build
Date: Sat, 09 May 2026 13:00:54 +0000
Message-ID: <518375.patch.f26c6ca69137@nixpkgs.nixlore.dev>
In-Reply-To: <518375@nixpkgs.nixlore.dev>
References: <518375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518375/commits/f26c6ca69137525f7a52c76c5a30452308f496f1
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kafka-delta-ingest/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ka/kafka-delta-ingest/package.nix b/pkgs/by-name/ka/kafka-delta-ingest/package.nix
index 072e50ebcc7b..9a397afcf8dc 100644
--- a/pkgs/by-name/ka/kafka-delta-ingest/package.nix
+++ b/pkgs/by-name/ka/kafka-delta-ingest/package.nix
@@ -40,6 +40,9 @@ rustPlatform.buildRustPackage {
     rdkafka
   ];
 
+  # #![deny(warnings)] breaks the build when newer rustc emits new lints.
+  env.RUSTFLAGS = "--cap-lints warn";
+
   cargoLock = {
     lockFile = ./Cargo.lock;
   };
