From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.asn1ate: mark broken
Date: Wed, 03 Jun 2026 13:20:00 +0000
Message-ID: <527557.patch.e342d0e0a288@nixpkgs.nixlore.dev>
In-Reply-To: <527557@nixpkgs.nixlore.dev>
References: <527557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527557/commits/e342d0e0a288ef71483261dd1c7b727f2082b075
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/asn1ate/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/asn1ate/default.nix b/pkgs/development/python-modules/asn1ate/default.nix
index 2eb3138a5d1c..815c0c968bd6 100644
--- a/pkgs/development/python-modules/asn1ate/default.nix
+++ b/pkgs/development/python-modules/asn1ate/default.nix
@@ -30,5 +30,7 @@ buildPythonPackage (finalAttrs: {
     mainProgram = "asn1ate";
     license = lib.licenses.bsd3;
     platforms = lib.platforms.unix;
+    # builds fine but fails to parse most ASN.1 files at runtime
+    broken = true;
   };
 })
