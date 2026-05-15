From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] signal-backup-deduplicator: fix build with protobuf 34
Date: Fri, 15 May 2026 06:59:21 +0000
Message-ID: <520344.patch.60160cbf95b4@nixpkgs.nixlore.dev>
In-Reply-To: <520344@nixpkgs.nixlore.dev>
References: <520344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520344/commits/60160cbf95b4118ac7b88b822a3491684bf54efd
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/signal-backup-deduplicator/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/si/signal-backup-deduplicator/package.nix b/pkgs/by-name/si/signal-backup-deduplicator/package.nix
index 5c098d7d46df..b4d496a8c88f 100644
--- a/pkgs/by-name/si/signal-backup-deduplicator/package.nix
+++ b/pkgs/by-name/si/signal-backup-deduplicator/package.nix
@@ -25,6 +25,9 @@ stdenv.mkDerivation {
     cryptopp
   ];
 
+  # Discards [[nodiscard]] return from ParseFromArray (protobuf 34).
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=unused-result";
+
   meta = {
     description = "Generate chunked backups for Signal messages";
     homepage = "https://gitlab.com/gerum/signal-backup-deduplicator";
