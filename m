From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ltrace: fix test failure with PIE
Date: Tue, 07 Oct 2025 15:56:12 +0000
Message-ID: <449551.patch.f9627d40ad5f@nixpkgs.nixlore.dev>
In-Reply-To: <449551@nixpkgs.nixlore.dev>
References: <449551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449551/commits/f9627d40ad5f31222c0659d9beafdbcced63345f
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #439314

Co-authored-by: Martin Joerg <martin.joerg@gmail.com>
---
 pkgs/by-name/lt/ltrace/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/lt/ltrace/package.nix b/pkgs/by-name/lt/ltrace/package.nix
index 80a3321e7542..79247dd7837f 100644
--- a/pkgs/by-name/lt/ltrace/package.nix
+++ b/pkgs/by-name/lt/ltrace/package.nix
@@ -48,6 +48,11 @@ stdenv.mkDerivation {
     ./testsuite-newfstatat.patch
     # https://gitlab.com/cespedes/ltrace/-/merge_requests/15
     ./sysdeps-x86.patch
+    # print-instruction-pointer.exp doesn't expect ASLR
+    (fetchurl {
+      url = "https://github.com/gentoo/gentoo/raw/a2eb7e103ec985ff90f59e722e0a8a43373972a2/dev-debug/ltrace/files/ltrace-0.7.3-print-test-pie.patch";
+      hash = "sha256-QRsUoN3WLzfiY5GDPwVYXtJPFMJt6rcc6eE96SAtI6Q=";
+    })
   ];
 
   doCheck = true;
