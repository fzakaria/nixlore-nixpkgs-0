From: "Bobbe" <maxschlecht@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] platformio: fix pinned marshmallow package
Date: Sat, 10 Jan 2026 13:15:16 +0000
Message-ID: <478727.patch.aa1186f52487@nixpkgs.nixlore.dev>
In-Reply-To: <478727@nixpkgs.nixlore.dev>
References: <478727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478727/commits/aa1186f5248706a0aaf7fa125fd78f08cd7950b5
X-GitHub-Login: 30350n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/platformio-core/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pl/platformio-core/package.nix b/pkgs/by-name/pl/platformio-core/package.nix
index f14cbc5fa303..146158b198e6 100644
--- a/pkgs/by-name/pl/platformio-core/package.nix
+++ b/pkgs/by-name/pl/platformio-core/package.nix
@@ -23,6 +23,8 @@ let
           tag = version;
           hash = "sha256-l5pEhv8D6jRlU24SlsGQEkXda/b7KUdP9mAqrZCbl38=";
         };
+
+        propagatedBuildInputs = with python3.pkgs; [ packaging ];
       });
     };
   };
