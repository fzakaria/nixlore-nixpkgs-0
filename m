From: "Shogo Takata" <shogo-takata@st.go.tuat.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mozc: fix ibus component path
Date: Tue, 24 Mar 2026 03:53:32 +0000
Message-ID: <502923.patch.1f28fceba800@nixpkgs.nixlore.dev>
In-Reply-To: <502923@nixpkgs.nixlore.dev>
References: <502923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502923/commits/1f28fceba8009f14d2e2430b497fcb6dbf5444e6
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The path was set to 'ibus/components' but should be 'ibus/component'.
This caused GNOME (and possibly other desktop environments) to fail to
recognize the input method.
---
 pkgs/by-name/mo/mozc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/mozc/package.nix b/pkgs/by-name/mo/mozc/package.nix
index 200e49447cd8..a3552d301d0c 100644
--- a/pkgs/by-name/mo/mozc/package.nix
+++ b/pkgs/by-name/mo/mozc/package.nix
@@ -111,7 +111,7 @@ buildBazelPackage rec {
   ''
   + (lib.optionalString withIbus ''
     install -Dm555 "bazel-bin/unix/ibus/ibus_mozc"          "$out/lib/ibus-mozc/ibus-engine-mozc"
-    install -Dm555 "bazel-bin/unix/ibus/mozc.xml"           "$out/share/ibus/components/mozc.xml"
+    install -Dm555 "bazel-bin/unix/ibus/mozc.xml"           "$out/share/ibus/component/mozc.xml"
     install -d "$out/share/ibus-mozc/"
     for icon in $out/share/icons/mozc/*.png
     do
