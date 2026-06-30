From: "Taeer Bar-Yam" <taeer@bar-yam.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] nixos/nominatim: explain setting user agent
Date: Tue, 30 Jun 2026 07:52:37 +0000
Message-ID: <536923.patch.47c3d5009ae6@nixpkgs.nixlore.dev>
In-Reply-To: <536923@nixpkgs.nixlore.dev>
References: <536923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536923/commits/47c3d5009ae698c11026fc490ec40552631b7695
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/search/nominatim.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/search/nominatim.nix b/nixos/modules/services/search/nominatim.nix
index 95a5df9ce10f..79dd57d46746 100644
--- a/nixos/modules/services/search/nominatim.nix
+++ b/nixos/modules/services/search/nominatim.nix
@@ -476,6 +476,8 @@ in
             trap 'rm -rf "$STATE_DIRECTORY/wikimedia-importance.sql.gz" "$STATE_DIRECTORY/secondary_importance.sql.gz"' EXIT
 
             echo ">>> downloading wikimedia importance files"
+            # Nominatim Usage Policy requires us to specify a user agent. Otherwise we get 403
+            # SEE: https://operations.osmfoundation.org/policies/nominatim/#requirements
             curl --silent -L -A "Wget/1.21.2" ${cfg.importanceData.url} -o "$STATE_DIRECTORY/wikimedia-importance.sql.gz"
             curl --silent -L -A "Wget/1.21.2" ${cfg.importanceData.secondaryUrl} -o "$STATE_DIRECTORY/secondary_importance.sql.gz"
 
