From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] snes9x: patch CVE-2026-134856
Date: Sat, 05 Dec 2026 01:12:50 +0000
Message-ID: <597747.patch.89670b5dde39@nixpkgs.nixlore.dev>
In-Reply-To: <597747@nixpkgs.nixlore.dev>
References: <597747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597747/commits/89670b5dde3941c3864d5f8fefc387758a483ae5
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 68f5bae2196025dfd1a2a24afea67c0687d3c107)
---
 pkgs/by-name/sn/snes9x/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/sn/snes9x/package.nix b/pkgs/by-name/sn/snes9x/package.nix
index 5539a8e62f20..8df59800921c 100644
--- a/pkgs/by-name/sn/snes9x/package.nix
+++ b/pkgs/by-name/sn/snes9x/package.nix
@@ -50,6 +50,11 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/snes9xgit/snes9x/commit/96b366100172723f6314c40e237b370f4f7b59f4.patch";
       hash = "sha256-oYj0vqAeChlXNnuQOAmrg7x9SU0qH18r7+1wLe981oc=";
     })
+    (fetchpatch {
+      name = "CVE-2026-134856.patch";
+      url = "https://github.com/snes9xgit/snes9x/commit/9a7ccd07e162f724ad36fff54b3dc44b23f3fc8b.patch";
+      hash = "sha256-jVcJRGE4bWLmUAf/7LP0UdypgJ6kcSxfjc4PTeYJ0nw=";
+    })
   ];
 
   nativeBuildInputs = [
