From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ksnip: remove /usr/bin in .desktop file
Date: Wed, 22 Jul 2026 00:24:27 +0000
Message-ID: <544387.patch.42cf0fed7422@nixpkgs.nixlore.dev>
In-Reply-To: <544387@nixpkgs.nixlore.dev>
References: <544387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544387/commits/42cf0fed74227bf768c59313dd062948db360c32
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ks/ksnip/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ks/ksnip/package.nix b/pkgs/by-name/ks/ksnip/package.nix
index 462b646d1e96..7b7700200fdc 100644
--- a/pkgs/by-name/ks/ksnip/package.nix
+++ b/pkgs/by-name/ks/ksnip/package.nix
@@ -36,6 +36,11 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.qtsvg
   ];
 
+  postPatch = ''
+    substituteInPlace desktop/org.ksnip.ksnip.desktop \
+      --replace-fail "Exec=/usr/bin/ksnip" "Exec=ksnip"
+  '';
+
   meta = {
     homepage = "https://github.com/ksnip/ksnip";
     description = "Cross-platform screenshot tool with many annotation features";
