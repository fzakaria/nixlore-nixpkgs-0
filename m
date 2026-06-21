From: "Gerhard Schwanzer" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qelectrotech: fix resource paths
Date: Sun, 21 Jun 2026 16:33:11 +0000
Message-ID: <533961.patch.8e1cec30c70b@nixpkgs.nixlore.dev>
In-Reply-To: <533961@nixpkgs.nixlore.dev>
References: <533961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533961/commits/8e1cec30c70b6ec6b50d194e7e46a2e181b66612
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pass QElectroTech resource directories through the Qt wrapper so elements, title blocks and translations are loaded from $out instead of upstream defaults.

Closes #534359

Assisted-by: pi coding agent / Mika (OpenAI GPT-5.5)
---
 pkgs/by-name/qe/qelectrotech/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/qe/qelectrotech/package.nix b/pkgs/by-name/qe/qelectrotech/package.nix
index 2112a1f26c2e..1ea2780bd8af 100644
--- a/pkgs/by-name/qe/qelectrotech/package.nix
+++ b/pkgs/by-name/qe/qelectrotech/package.nix
@@ -63,6 +63,15 @@ stdenv.mkDerivation rec {
     pugixml
   ];
 
+  qtWrapperArgs = [
+    "--add-flags"
+    "--common-elements-dir=${placeholder "out"}/share/qelectrotech/elements"
+    "--add-flags"
+    "--common-tbt-dir=${placeholder "out"}/share/qelectrotech/titleblocks"
+    "--add-flags"
+    "--lang-dir=${placeholder "out"}/share/qelectrotech/lang"
+  ];
+
   installPhase = ''
     runHook preInstall
 
