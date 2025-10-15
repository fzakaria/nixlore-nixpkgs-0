From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] samba: backport security patches from 4.21.9
Date: Wed, 15 Oct 2025 22:41:26 +0000
Message-ID: <452396.patch.df7374e46033@nixpkgs.nixlore.dev>
In-Reply-To: <452396@nixpkgs.nixlore.dev>
References: <452396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452396/commits/df7374e46033801cf412c4bb7eda4d3064011421
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.samba.org/samba/security/CVE-2025-10230.html
https://www.samba.org/samba/security/CVE-2025-9640.html

Fixes: CVE-2025-9640, CVE-2025-10230
---
 pkgs/servers/samba/4.x.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
index 967fa91ce2d8..1e6776e8191b 100644
--- a/pkgs/servers/samba/4.x.nix
+++ b/pkgs/servers/samba/4.x.nix
@@ -104,6 +104,15 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://gitlab.com/raboof/samba/-/commit/9995c5c234ece6888544cdbe6578d47e83dea0b5.patch";
       hash = "sha256-TVKK/7wGsfP1pVf8o1NwazobiR8jVJCCMj/FWji3f2A=";
     })
+    (fetchpatch {
+      name = "CVE-2025-9640_CVE-2025-10230.patch";
+      url = "https://www.samba.org/samba/ftp/patches/security/samba-4.21.9-security-2025-10-15.patch";
+      hash = "sha256-AFYffcep1EgdkjOkQUki8XCBLgrWeTqVbfXL5gVPcaY=";
+      excludes = [
+        # does not exist in 4.20.x
+        "selftest/knownfail.d/samba4.nbt.wins.wins_bad_names"
+      ];
+    })
   ];
 
   nativeBuildInputs = [
