From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/31] electron: set strictDeps to true, enable __structuredAttrs
Date: Mon, 18 May 2026 14:15:45 +0000
Message-ID: <521597.patch.054c84180932@nixpkgs.nixlore.dev>
In-Reply-To: <521597@nixpkgs.nixlore.dev>
References: <521597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521597/commits/054c841809328fb90eee4b4c3d9b0abccdf04bab
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 57cbfc402d3a90721c064785a7af80182ce9acf2)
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
