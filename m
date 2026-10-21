From: "Julian Stecklina" <julian.stecklina@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hostapd: fix CVE-2025-24912
Date: Wed, 21 Oct 2026 13:45:39 +0000
Message-ID: <576843.patch.3dd37910df53@nixpkgs.nixlore.dev>
In-Reply-To: <576843@nixpkgs.nixlore.dev>
References: <576843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576843/commits/3dd37910df5349ac70a131fa7dd0c0e63aa1ebd7
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport the patch for this RADIUS issue. Upstream is already one
version ahead and has the fix. The update was not backported, because
there are subtle changes in the config file format.

Not-cherry-picked-because: Unstable has hostapd 2.12 with the fix.
---
 pkgs/by-name/ho/hostapd/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/ho/hostapd/package.nix b/pkgs/by-name/ho/hostapd/package.nix
index 08dd0adfb6b8..7618eda4ecc1 100644
--- a/pkgs/by-name/ho/hostapd/package.nix
+++ b/pkgs/by-name/ho/hostapd/package.nix
@@ -45,6 +45,18 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://w1.fi/security/2026-1/0004-AP-MLD-Verify-AP-MLD-link-ID-validity-before-updatin.patch";
       hash = "sha256-Kw1xJUpVrZofPlHRzjNm/sVqkEyww342nL1g/BncX1U=";
     })
+
+    # CVE-2025-24912: https://jvn.jp/en/jp/JVN19358384/
+    (fetchpatch {
+      name = "CVE-2025-24912-1.patch";
+      url = "https://w1.fi/cgit/hostap/patch/?id=726432d7622cc0088ac353d073b59628b590ea44";
+      hash = "sha256-C1V+WiUnmQwAZcJdbZluOejv3fSu7wmS24OeBjply/o=";
+    })
+    (fetchpatch {
+      name = "CVE-2025-24912-2.patch";
+      url = "https://w1.fi/cgit/hostap/patch/?id=339a334551ca911187cc870f4f97ef08e11db109";
+      hash = "sha256-8NtSLj5ASnNZ9A2MdiSYoa1Fv+t/vmTX1JinfA/bI9Y=";
+    })
   ];
 
   outputs = [
