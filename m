From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zipline: add knownVulnerabilities
Date: Fri, 13 Nov 2026 00:19:09 +0000
Message-ID: <587437.patch.44ef4cb25bd0@nixpkgs.nixlore.dev>
In-Reply-To: <587437@nixpkgs.nixlore.dev>
References: <587437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587437/commits/44ef4cb25bd038a8efda3c4e5661b2ee2a686e7d
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: updated to non-vulnerable version on master, but update contains breaking changes
---
 pkgs/by-name/zi/zipline/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/zi/zipline/package.nix b/pkgs/by-name/zi/zipline/package.nix
index 87b390254ae1..1abd1f2d781b 100644
--- a/pkgs/by-name/zi/zipline/package.nix
+++ b/pkgs/by-name/zi/zipline/package.nix
@@ -142,5 +142,12 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ defelo ];
     mainProgram = "zipline";
     platforms = lib.platforms.linux;
+    knownVulnerabilities = [
+      # https://github.com/NixOS/nixpkgs/issues/587349
+      "CVE-2026-126932: Disabled MIME Type Policy Bypass via File Metadata Update"
+      "CVE-2026-126933: Disabled Extensions Upload Filter Bypass via Extension Format Mismatch"
+      "CVE-2026-126934: Rate Limit Bypass via Spoofed X-Forwarded-For"
+      "CVE-2026-126935: maxViews Limit Bypass via Race Condition"
+    ];
   };
 })
