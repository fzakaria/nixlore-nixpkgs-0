From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] platformio: disable failing test in overriden marshmallow
Date: Fri, 26 Jun 2026 23:17:28 +0000
Message-ID: <535855.patch.3d2d83769d69@nixpkgs.nixlore.dev>
In-Reply-To: <535855@nixpkgs.nixlore.dev>
References: <535855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535855/commits/3d2d83769d69847322e2fc806834aa6090b325e0
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/platformio-core/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pl/platformio-core/package.nix b/pkgs/by-name/pl/platformio-core/package.nix
index f335bbe37d0d..13412ef77db5 100644
--- a/pkgs/by-name/pl/platformio-core/package.nix
+++ b/pkgs/by-name/pl/platformio-core/package.nix
@@ -24,7 +24,12 @@ let
           hash = "sha256-l5pEhv8D6jRlU24SlsGQEkXda/b7KUdP9mAqrZCbl38=";
         };
 
-        propagatedBuildInputs = with python3.pkgs; [ packaging ];
+        dependencies = with python3.pkgs; [ packaging ];
+
+        disabledTests = [
+          # 'year must be in 1..9999, not 292278994' instead of 'out of range'
+          "test_from_timestamp_with_overflow_value"
+        ];
       });
     };
   };
