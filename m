From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] etherpad-lite: mark vulnerable
Date: Thu, 15 Oct 2026 11:25:20 +0000
Message-ID: <574416.patch.ec484f4b46d8@nixpkgs.nixlore.dev>
In-Reply-To: <574416@nixpkgs.nixlore.dev>
References: <574416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574416/commits/ec484f4b46d8a238334ce2eb1d3a2cd5db30fd53
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version shipped in nixpkgs is currently quite outdated and upstream has published multiple security reports.

(cherry picked from commit f91a9e71f8d79640b3050b974e36a194f17d15c8)
---
 pkgs/by-name/et/etherpad-lite/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/et/etherpad-lite/package.nix b/pkgs/by-name/et/etherpad-lite/package.nix
index b6736566c593..1ce2cf6c70b4 100644
--- a/pkgs/by-name/et/etherpad-lite/package.nix
+++ b/pkgs/by-name/et/etherpad-lite/package.nix
@@ -94,5 +94,19 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.asl20;
     mainProgram = "etherpad-lite";
     platforms = lib.platforms.unix;
+    knownVulnerabilities = [
+      "CVE-2026-55090: Stored XSS in HTML export via unescaped attribute-pool values"
+      "GHSA-92hr-gmr6-h8cp: Hardening: weak token RNG, login timing, plugin path handling, API request handling"
+      "CVE-2026-55089: JWT `admin` claim presence-only check lets non-admin OAuth users invoke every Etherpad HTTP API endpoint"
+      "CVE-2026-55088: Device-to-device author-token transfer endpoint is replayable, never expires, and exposes the cleartext author token"
+      "CVE-2026-55087: x-proxy-path header reflected into admin HTML/JS/CSS (cache-poisoning XSS) and concatenated into redirect (open-redirect)"
+      "CVE-2026-55086: Import/export use Math.random() for temp file paths; predictable paths on shared /tmp enable symlink-based file overwrite"
+      "CVE-2026-55085: Improper Neutralization of Input During Web Page Generation ('Cross-site Scripting') in etherpad-lite"
+      "GHSA-6vx2-3gwr-958v: Stored XSS in HTML diff export via unescaped author color values in getHTMLFromAtext "
+      "GHSA-62cj-9j72-mfrh: OIDC interactive login accepts the literal \"undefined\"/\"null\" as the password for accounts that have none"
+      "GHSA-4mx2-rqx5-2pp6: Forged tag: class token via a space in a start attribute gives stored XSS in appendSpan"
+      "GHSA-38vj-95q4-gwvx: OIDC: a user whose sub matches a configured client_id is treated as client_credentials and gets admin API access"
+      "etherpad-lite is currently outdated within nixpkgs. An update is needed: https://github.com/NixOS/nixpkgs/issues/572875"
+    ];
   };
 })
