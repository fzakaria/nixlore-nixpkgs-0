From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cassandra.updateScript: trust Stefan Miklosovic's release key
Date: Sun, 18 Oct 2026 11:53:32 +0000
Message-ID: <575580.patch.45713a41d055@nixpkgs.nixlore.dev>
In-Reply-To: <575580@nixpkgs.nixlore.dev>
References: <575580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575580/commits/45713a41d055fe190f1c693377adfe99033636dc
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

4.1.12 is signed by 7464AAD9068241C50BA6A26232F35CB2F546D93E, which
wasn't trusted by the script yet.

Three sources tie the key to a Cassandra PMC member:
- https://downloads.apache.org/cassandra/KEYS,
- the ASF committer key registry at
  https://people.apache.org/keys/committer/smiklosovic.asc,
- the PMC roster in https://whimsy.apache.org/public/committee-info.json
  (member since 2024-08-14).

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Robert Hensing <robert@roberthensing.nl>
---
 pkgs/servers/nosql/cassandra/update-script.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/nosql/cassandra/update-script.nix b/pkgs/servers/nosql/cassandra/update-script.nix
index 4cbcbe12861e..68598e5e90fe 100644
--- a/pkgs/servers/nosql/cassandra/update-script.nix
+++ b/pkgs/servers/nosql/cassandra/update-script.nix
@@ -45,7 +45,11 @@ writeScript "update-cassandra_${generation}" ''
 
   # See https://downloads.apache.org/cassandra/KEYS
   # Make sure that any new key corresponds to someone on the project
-  for key in A4C465FEA0C552561A392A61E91335D77E3E87CB; do
+  # Michael Semb Wever (mck), Stefan Miklosovic (smiklosovic)
+  for key in \
+    A4C465FEA0C552561A392A61E91335D77E3E87CB \
+    7464AAD9068241C50BA6A26232F35CB2F546D93E \
+    ; do
     gpg --trustdb-name "$tmp/trust.db" --batch --recv-keys "$key"
     echo "$key:5:" | gpg --trustdb-name "$tmp/trust.db" --batch --import-ownertrust
   done
