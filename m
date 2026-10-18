From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cassandra.updateScript: write SRI hashes
Date: Sun, 18 Oct 2026 11:53:33 +0000
Message-ID: <575580.patch.fc69368d4b1b@nixpkgs.nixlore.dev>
In-Reply-To: <575580@nixpkgs.nixlore.dev>
References: <575580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575580/commits/fc69368d4b1b6df93ff9822765cd2075ae961b73
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... instead of base32, as preferred by the last contributor.
Couldn't do it with a flag, so here we go.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/servers/nosql/cassandra/update-script.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/nosql/cassandra/update-script.nix b/pkgs/servers/nosql/cassandra/update-script.nix
index 68598e5e90fe..7c7dae68b101 100644
--- a/pkgs/servers/nosql/cassandra/update-script.nix
+++ b/pkgs/servers/nosql/cassandra/update-script.nix
@@ -56,6 +56,7 @@ writeScript "update-cassandra_${generation}" ''
   gpg --trustdb-name "$tmp/trust.db" --batch --verify --trust-model direct $tmp/src.tar.gz.asc $tmp/src.tar.gz
 
   hash="$(nix-prefetch-url "file://$tmp/src.tar.gz")"
+  hash="$(nix --extra-experimental-features nix-command hash convert --hash-algo sha256 --to sri "$hash")"
   cat >${filename} <<EOF
   {
     "version": "$version",
