From: "ooonea" <35407790+ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hostapd: fix Hostap advisory 2026-5
Date: Wed, 02 Dec 2026 10:06:09 +0000
Message-ID: <596532.patch.7f0556950c53@nixpkgs.nixlore.dev>
In-Reply-To: <596532@nixpkgs.nixlore.dev>
References: <596532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596532/commits/7f0556950c53412ac64b3f82999327750a722067
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6.2 Sol)
---
 pkgs/by-name/ho/hostapd/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ho/hostapd/package.nix b/pkgs/by-name/ho/hostapd/package.nix
index 39f264e4eb4a..85783defa59a 100644
--- a/pkgs/by-name/ho/hostapd/package.nix
+++ b/pkgs/by-name/ho/hostapd/package.nix
@@ -57,6 +57,13 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://w1.fi/cgit/hostap/patch/?id=339a334551ca911187cc870f4f97ef08e11db109";
       hash = "sha256-8NtSLj5ASnNZ9A2MdiSYoa1Fv+t/vmTX1JinfA/bI9Y=";
     })
+
+    # Hostap security advisory 2026-5: https://w1.fi/security/2026-5/
+    (fetchpatch {
+      name = "hostap-2026-5.patch";
+      url = "https://git.w1.fi/cgit/hostap/patch/?id=aa02cfa569477f67f3915c8b9a83d1a7ca93693d";
+      hash = "sha256-Ui7lc0YVBhrC9WO+V85f1e7iFPiVtaIviDqcaKX8ZUM=";
+    })
   ];
 
   outputs = [
