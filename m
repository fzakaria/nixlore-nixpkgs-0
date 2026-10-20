From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastdds: mark as broken on aarch64-linux
Date: Tue, 20 Oct 2026 18:15:29 +0000
Message-ID: <576498.patch.22f15729dac5@nixpkgs.nixlore.dev>
In-Reply-To: <576498@nixpkgs.nixlore.dev>
References: <576498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576498/commits/22f15729dac506e48034a6b63e6046c441c5a1dc
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fastdds/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/fa/fastdds/package.nix b/pkgs/by-name/fa/fastdds/package.nix
index b3c4af1f4288..b90014582b78 100644
--- a/pkgs/by-name/fa/fastdds/package.nix
+++ b/pkgs/by-name/fa/fastdds/package.nix
@@ -61,5 +61,9 @@ stdenv.mkDerivation (finalAttrs: {
       panicgh
     ];
     platforms = lib.platforms.linux;
+
+    # Build failure in old version of vendored sqlite3
+    # https://github.com/eProsima/Fast-DDS/issues/6570
+    broken = stdenv.hostPlatform.isAarch64;
   };
 })
