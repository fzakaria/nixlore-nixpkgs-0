From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] ovn: fix chassis index allocation and binary lookup
Date: Fri, 25 Sep 2026 02:37:34 +0000
Message-ID: <566699.patch.3c64a0ac5c7e@nixpkgs.nixlore.dev>
In-Reply-To: <566699@nixpkgs.nixlore.dev>
References: <566699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566699/commits/3c64a0ac5c7e05d20043b7cb8399efb3ecd305ee
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fetch upstream fixes to serialize concurrent chassis index allocation,
retry storing indices after failed transactions, find ovn-appctl in
OVN’s binary directory, and prefer configured binaries over caller PATH.

The OVN module added in subsequent commits needs these fixes to run
multiple controllers and manage services through ovn-ctl.

Assisted-by: Codex, gpt-5.6-sol high
---
 pkgs/by-name/ov/ovn/package.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/by-name/ov/ovn/package.nix b/pkgs/by-name/ov/ovn/package.nix
index 2d8ec8b4c73e..96b3820cf053 100644
--- a/pkgs/by-name/ov/ovn/package.nix
+++ b/pkgs/by-name/ov/ovn/package.nix
@@ -57,6 +57,24 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/ovn-org/ovn/commit/fb3dbe3d9fb0c4e46874480b6ad30b4014b24b03.patch";
       hash = "sha256-C3nucwyyouMY+CcfZQJrwIlpqq9Oh6vwuxKDKHnsQBA=";
     })
+    # Retry storing chassis indices and serialize concurrent allocations.
+    (fetchpatch {
+      url = "https://github.com/ovn-org/ovn/commit/cb3f002fcb4fa7987e63a40332bccdee96286311.patch";
+      hash = "sha256-Ol8Qj5THNM6miWhHuk95yioHhHr/W+zRWhNtXkG2nBw=";
+    })
+    (fetchpatch {
+      url = "https://github.com/ovn-org/ovn/commit/8e66599f4c152541fa69a361969ea1b70ed1c086.patch";
+      hash = "sha256-1Et1OX2MXZ9NhcJvdvK2s5VViNORpq8UF7bn5DjSGYE=";
+    })
+    # Use the configured OVN binary directories.
+    (fetchpatch {
+      url = "https://github.com/ovn-org/ovn/commit/b09bdd1aab6b73b77ca864470c00d2760892e7e7.patch";
+      hash = "sha256-ghQEaV/7Hxd4x++UR5UtoghXJJ/xr13xat3zqGTAb2U=";
+    })
+    (fetchpatch {
+      url = "https://github.com/ovn-org/ovn/commit/196afaf300bcd5a50a68917ba6c96282752a2b02.patch";
+      hash = "sha256-4Mo3SWbFcm1GM5jPfqTp71YUDtDn/BzrU8gB7fzb640=";
+    })
   ];
 
   nativeBuildInputs = [
