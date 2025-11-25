From: "Max Dexheimer" <maxdexh03@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tdf: Remove profiling script
Date: Tue, 25 Nov 2025 10:48:15 +0000
Message-ID: <464883.patch.6bfe1ddfa370@nixpkgs.nixlore.dev>
In-Reply-To: <464883@nixpkgs.nixlore.dev>
References: <464883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464883/commits/6bfe1ddfa3701c3ee3f823d1038ef9a6c8b4e2fd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5df421ee1ed420d98347328a32c4d43544deab3d)
---
 pkgs/by-name/td/tdf/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/td/tdf/package.nix b/pkgs/by-name/td/tdf/package.nix
index e0a979900378..81b2a0bf1ecd 100644
--- a/pkgs/by-name/td/tdf/package.nix
+++ b/pkgs/by-name/td/tdf/package.nix
@@ -44,4 +44,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "tdf";
     platforms = lib.platforms.unix;
   };
+
+  # Only used for development
+  postInstall = ''
+    rm "$out/bin/for_profiling"
+  '';
 })
