From: "Yorick van Pelt" <yorick@yorickvanpelt.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] asterisk-module-sscp: mark as broken on version >=21
Date: Sun, 19 Oct 2025 15:40:33 +0000
Message-ID: <453553.patch.d6177ed00b3e@nixpkgs.nixlore.dev>
In-Reply-To: <453553@nixpkgs.nixlore.dev>
References: <453553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453553/commits/d6177ed00b3e537e5c4bc3410fcf9e08561f6eff
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/asterisk-module-sccp/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/as/asterisk-module-sccp/package.nix b/pkgs/by-name/as/asterisk-module-sccp/package.nix
index 6c9af1bc9d09..3c99f0030cc5 100644
--- a/pkgs/by-name/as/asterisk-module-sccp/package.nix
+++ b/pkgs/by-name/as/asterisk-module-sccp/package.nix
@@ -40,5 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Replacement for the SCCP channel driver in Asterisk";
     license = lib.licenses.gpl1Only;
     maintainers = with lib.maintainers; [ das_j ];
+    # https://github.com/chan-sccp/chan-sccp/issues/609
+    broken = lib.versionAtLeast (lib.getVersion asterisk) "21";
   };
 })
