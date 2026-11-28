From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zoom-us: preserve the vendor signature on Darwin
Date: Sat, 28 Nov 2026 07:52:32 +0000
Message-ID: <594485.patch.2286e46bb49e@nixpkgs.nixlore.dev>
In-Reply-To: <594485@nixpkgs.nixlore.dev>
References: <594485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594485/commits/2286e46bb49e52e913a054bb56cd94d882c05b28
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6.2-sol)
---
 pkgs/by-name/zo/zoom-us/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/zo/zoom-us/package.nix b/pkgs/by-name/zo/zoom-us/package.nix
index 624872e803ca..7ddfc0387d88 100644
--- a/pkgs/by-name/zo/zoom-us/package.nix
+++ b/pkgs/by-name/zo/zoom-us/package.nix
@@ -128,6 +128,8 @@ let
     '';
 
     dontPatchELF = true;
+    # Stripping replaces the signature on the vendor-signed app.
+    dontStrip = if stdenv.hostPlatform.isDarwin then true else null;
 
     passthru.updateScript = ./update.sh;
     passthru.tests.nixos-module = nixosTests.zoom-us;
