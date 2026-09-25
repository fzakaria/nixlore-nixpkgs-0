From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] ovn: fix ACL CT TCP tests with newer Ncat
Date: Fri, 25 Sep 2026 02:37:37 +0000
Message-ID: <566699.patch.0cba821be3e5@nixpkgs.nixlore.dev>
In-Reply-To: <566699@nixpkgs.nixlore.dev>
References: <566699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566699/commits/0cba821be3e55e9db31cdce93db1f86066cbb177
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport the listener --no-shutdown fix so Ncat clients do not exit
before sending the test data. This fixes the intermittent system test
failure seen with Ncat 7.96 and newer.
---
 pkgs/by-name/ov/ovn/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ov/ovn/package.nix b/pkgs/by-name/ov/ovn/package.nix
index 952e5d443953..8eb91262fc65 100644
--- a/pkgs/by-name/ov/ovn/package.nix
+++ b/pkgs/by-name/ov/ovn/package.nix
@@ -75,6 +75,11 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/ovn-org/ovn/commit/196afaf300bcd5a50a68917ba6c96282752a2b02.patch";
       hash = "sha256-4Mo3SWbFcm1GM5jPfqTp71YUDtDn/BzrU8gB7fzb640=";
     })
+    # Prevent early listener FINs from interrupting ACL CT TCP tests.
+    (fetchpatch {
+      url = "https://github.com/ovn-org/ovn/commit/aa02ed31006e11b556ee8d1f6dc9e2539e2b70d2.patch";
+      hash = "sha256-PLA7jP8p7uxvlJbGicxmRg4ueKW/pOMlNpphJ0epSLw=";
+    })
   ];
 
   nativeBuildInputs = [
