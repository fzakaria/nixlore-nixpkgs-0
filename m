From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] gnuradioMinimal: allow to override the features attrset
Date: Thu, 14 Aug 2025 20:46:11 +0000
Message-ID: <433777.patch.3b6d3ac76d6e@nixpkgs.nixlore.dev>
In-Reply-To: <433777@nixpkgs.nixlore.dev>
References: <433777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433777/commits/3b6d3ac76d6efe9ce80ad3d6467040b9780b2720
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnuradioMinimal/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gn/gnuradioMinimal/package.nix b/pkgs/by-name/gn/gnuradioMinimal/package.nix
index 8dd2039cbe3e..d6ff9b63df9a 100644
--- a/pkgs/by-name/gn/gnuradioMinimal/package.nix
+++ b/pkgs/by-name/gn/gnuradioMinimal/package.nix
@@ -3,6 +3,7 @@
   volk,
   uhdMinimal,
   packageOverrides ? (self: super: { }),
+  unwrappedFeaturesOverride ? { },
 }:
 # A build without gui components and other utilities not needed for end user
 # libraries
@@ -28,6 +29,7 @@ gnuradio.override {
       # Doesn't make it reference python eventually, but makes reverse
       # dependencies require python to use cmake files of GR.
       gr-ctrlport = false;
-    };
+    }
+    // unwrappedFeaturesOverride;
   };
 }
