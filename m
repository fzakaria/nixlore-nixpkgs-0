From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] strongswan: apply patch for CVE-2025-9615
Date: Sat, 03 Jan 2026 20:22:42 +0000
Message-ID: <476689.patch.74dfd78702cc@nixpkgs.nixlore.dev>
In-Reply-To: <476689@nixpkgs.nixlore.dev>
References: <476689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476689/commits/74dfd78702cc288228eaf017936309ab47c859a1
X-GitHub-Login: egasimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: package has already advanced to the next major version on unstable
---
 pkgs/by-name/st/strongswan/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/st/strongswan/package.nix b/pkgs/by-name/st/strongswan/package.nix
index 8888b2a074f1..b8e532e3775f 100644
--- a/pkgs/by-name/st/strongswan/package.nix
+++ b/pkgs/by-name/st/strongswan/package.nix
@@ -91,6 +91,10 @@ stdenv.mkDerivation rec {
       url = "https://download.strongswan.org/security/CVE-2025-62291/strongswan-4.4.0-6.0.2_eap_mschapv2_failure_request_len.patch";
       hash = "sha256-9aUGGTeSrI9Ji8MfnsVZ6KrGMOB/5RuWZ/WQhY5E4+c=";
     })
+    (fetchurl {
+      url = "https://download.strongswan.org/security/CVE-2025-9615/strongswan-5.9.12-6.0.3_nm_credential_access.patch";
+      hash = "sha256-AeVb5j0AKwApGzdfkPJFfxNdoHq3GRNZfOuontCLY64=";
+    })
   ];
 
   postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
