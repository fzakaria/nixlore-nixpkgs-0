From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] ovn: honor --no-monitor for database servers
Date: Fri, 25 Sep 2026 02:37:38 +0000
Message-ID: <566699.patch.8a980751d3e6@nixpkgs.nixlore.dev>
In-Reply-To: <566699@nixpkgs.nixlore.dev>
References: <566699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566699/commits/8a980751d3e6d18fd212979621d6dda10cbe727b
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Database startup unconditionally enables the OVS monitor despite the
existing --no-monitor option. Make it conditional so the NixOS module
can let systemd supervise and restart database servers directly.
---
 pkgs/by-name/ov/ovn/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ov/ovn/package.nix b/pkgs/by-name/ov/ovn/package.nix
index 8eb91262fc65..874f7cc1949d 100644
--- a/pkgs/by-name/ov/ovn/package.nix
+++ b/pkgs/by-name/ov/ovn/package.nix
@@ -57,6 +57,11 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/ovn-org/ovn/commit/fb3dbe3d9fb0c4e46874480b6ad30b4014b24b03.patch";
       hash = "sha256-C3nucwyyouMY+CcfZQJrwIlpqq9Oh6vwuxKDKHnsQBA=";
     })
+    # Allow systemd to supervise database servers directly.
+    (fetchpatch {
+      url = "https://github.com/ovn-org/ovn/commit/27d229960ae0c23683238b6a2744b8e31fa65e12.patch";
+      hash = "sha256-DT+jykJcsL9Kt0HbVk7e3X5p7S70sKMLSY6rRldZYeQ=";
+    })
     # Retry storing chassis indices and serialize concurrent allocations.
     (fetchpatch {
       url = "https://github.com/ovn-org/ovn/commit/cb3f002fcb4fa7987e63a40332bccdee96286311.patch";
