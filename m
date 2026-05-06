From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/31] electron: set strictDeps to true, enable __structuredAttrs
Date: Wed, 06 May 2026 10:42:30 +0000
Message-ID: <517263.patch.57cbfc402d3a@nixpkgs.nixlore.dev>
In-Reply-To: <517263@nixpkgs.nixlore.dev>
References: <517263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517263/commits/57cbfc402d3a90721c064785a7af80182ce9acf2
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/electron/wrapper.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/electron/wrapper.nix b/pkgs/development/tools/electron/wrapper.nix
index 412596a0629b..5f4b61abc575 100644
--- a/pkgs/development/tools/electron/wrapper.nix
+++ b/pkgs/development/tools/electron/wrapper.nix
@@ -40,5 +40,9 @@ stdenv.mkDerivation {
     unwrapped = electron-unwrapped;
     inherit (electron-unwrapped) headers dist;
   };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
   inherit (electron-unwrapped) meta;
 }
