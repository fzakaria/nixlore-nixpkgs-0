From: "Sami Jokela" <sami.jokela@satajo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/redshift: update colour temperature defaults to match upstream
Date: Sun, 06 Sep 2026 12:29:33 +0000
Message-ID: <560524.patch.749e370e121c@nixpkgs.nixlore.dev>
In-Reply-To: <560524@nixpkgs.nixlore.dev>
References: <560524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560524/commits/749e370e121c132bcf9d7573aa9add810fe47b5b
X-GitHub-Login: satajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Redshift's default colour temperatures were updated in version 1.12 to 6500K
during daytime and 4500K during night. The module's defaults were never updated
to match, keeping alive the incorrect behaviour where the screen is tinted warm
even during daytime when using default configuration.

The default values for both day- and nighttime colour temperatures are updated
to match upstream values, removing the incorrect daytime tinting and making
nighttime colour temperature slightly cooler.
---
 nixos/modules/services/x11/redshift.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/x11/redshift.nix b/nixos/modules/services/x11/redshift.nix
index 0ebde5bf642b..7baedf1ad50e 100644
--- a/nixos/modules/services/x11/redshift.nix
+++ b/nixos/modules/services/x11/redshift.nix
@@ -52,7 +52,7 @@ in
     temperature = {
       day = mkOption {
         type = types.ints.between 1000 25000;
-        default = 5500;
+        default = 6500;
         description = ''
           Colour temperature to use during the day, between
           `1000` and `25000` K.
@@ -60,7 +60,7 @@ in
       };
       night = mkOption {
         type = types.ints.between 1000 25000;
-        default = 3700;
+        default = 4500;
         description = ''
           Colour temperature to use at night, between
           `1000` and `25000` K.
