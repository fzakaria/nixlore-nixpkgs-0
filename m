From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] openssh: patch CVE-2025-61984 and CVE-2025-61985
Date: Thu, 09 Oct 2025 08:22:25 +0000
Message-ID: <450211.patch.47d91e131250@nixpkgs.nixlore.dev>
In-Reply-To: <450211@nixpkgs.nixlore.dev>
References: <450211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450211/commits/47d91e131250f7b9ec93f2444698b7432d00a727
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/openssh/common.nix | 26 ++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
index f5ce0df51172..44c19a9362a4 100644
--- a/pkgs/tools/networking/openssh/common.nix
+++ b/pkgs/tools/networking/openssh/common.nix
@@ -55,6 +55,32 @@ stdenv.mkDerivation (finalAttrs: {
 
     # See discussion in https://github.com/NixOS/nixpkgs/pull/16966
     ./dont_create_privsep_path.patch
+
+    # CVE-2025-61984:
+    # https://github.com/advisories/GHSA-hh67-847q-q3h9
+    # https://ubuntu.com/security/CVE-2025-61984#patch-details
+    (fetchpatch {
+      name = "CVE-2025-61984.patch";
+      url = "https://github.com/openssh/openssh-portable/commit/35d5917652106aede47621bb3f64044604164043.patch";
+      hunks = [ "2-" ];
+      hash = "sha256-HVnMrXCjUUerE7vENS5ZB+kJieVID9lLEkm12YHWi6A=";
+    })
+    # Fixes percent expansions test for the above.
+    (fetchpatch {
+      name = "CVE-2025-61984.test.patch";
+      url = "https://github.com/openssh/openssh-portable/commit/f64701ca25795548a61614d0b13391d6dfa7f38c.patch";
+      hunks = [ "2-" ];
+      hash = "sha256-6lxwwlDs9IUjoGHL2Orb6uJ3kTer/sXwm+cY/VWNDbI=";
+    })
+    # CVE-2025-61985:
+    # https://github.com/advisories/GHSA-8gmf-r74v-362p
+    # https://ubuntu.com/security/CVE-2025-61985#patch-details
+    (fetchpatch {
+      name = "CVE-2025-61985.patch";
+      url = "https://github.com/openssh/openssh-portable/commit/43b3bff47bb029f2299bacb6a36057981b39fdb0.patch";
+      hunks = [ "2-" ];
+      hash = "sha256-BCvaYGw6suLkQwzT9zJTYChLgX2TexzcNnBYzztFRYw=";
+    })
   ]
   ++ extraPatches;
 
