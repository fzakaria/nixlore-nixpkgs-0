From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zotero: mark the Firefox with knownVulnerabilities
Date: Sat, 10 Oct 2026 12:12:29 +0000
Message-ID: <572466.patch.4eb7681b3cb1@nixpkgs.nixlore.dev>
In-Reply-To: <572466@nixpkgs.nixlore.dev>
References: <572466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572466/commits/4eb7681b3cb16498983b6b7627d7e6508392e101
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Consequently the users have to explicitly allow it.
Perhaps it's overly pessimistic in this case,
but let's at least start like this.
---
 pkgs/by-name/zo/zotero/firefox-esr-140-bin.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/zo/zotero/firefox-esr-140-bin.nix b/pkgs/by-name/zo/zotero/firefox-esr-140-bin.nix
index 34d52c78eede..161ce79a6039 100644
--- a/pkgs/by-name/zo/zotero/firefox-esr-140-bin.nix
+++ b/pkgs/by-name/zo/zotero/firefox-esr-140-bin.nix
@@ -144,6 +144,9 @@ stdenv.mkDerivation {
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     platforms = builtins.attrNames sources;
     hydraPlatforms = [ ];
+    knownVulnerabilities = [
+      "Firefox ESR 140 reached end-of-life on 2026-10-13 and receives no further security fixes"
+    ];
     maintainers = with lib.maintainers; [ mynacol ];
     mainProgram = binaryName;
   };
