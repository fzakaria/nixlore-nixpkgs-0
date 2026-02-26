From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] frigate: pin transformers 4.x to support older hugginggface models
Date: Thu, 26 Feb 2026 15:36:06 +0000
Message-ID: <494409.patch.4c9be371f2a8@nixpkgs.nixlore.dev>
In-Reply-To: <494409@nixpkgs.nixlore.dev>
References: <494409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494409/commits/4c9be371f2a82af24471803518a61be5ca0b671a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The huggingface-hub pin is required for transformers 4.x support.
---
 pkgs/by-name/fr/frigate/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fr/frigate/package.nix b/pkgs/by-name/fr/frigate/package.nix
index 48eab52aea68..7dc8a3620169 100644
--- a/pkgs/by-name/fr/frigate/package.nix
+++ b/pkgs/by-name/fr/frigate/package.nix
@@ -39,6 +39,9 @@ let
           hash = "sha256-95xtUzzIxxvDtpHX/5uCHnTQTB8Fc08DZGUOR/SdKLs=";
         };
       });
+
+      huggingface-hub = super.huggingface-hub_0;
+      transformers = super.transformers_4;
     };
   };
   python3Packages = python.pkgs;
