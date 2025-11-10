From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] release-staging: add cargo (on Linux only)
Date: Mon, 10 Nov 2025 01:08:33 +0000
Message-ID: <460211.patch.474f2f7e6bba@nixpkgs.nixlore.dev>
In-Reply-To: <460211@nixpkgs.nixlore.dev>
References: <460211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460211/commits/474f2f7e6bba9732cc8d68184ca1bf23c00546d4
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cargo has rustc, python3, Meson, and CMake in its build-time closure.

I make it Linux-only, because our Darwin capacity on Hydra is more limited,
and I suspect that those cycles are better spent elsewhere.
---
 pkgs/top-level/release-staging.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/release-staging.nix b/pkgs/top-level/release-staging.nix
index 9099b378cd15..ba0aac53eb5e 100644
--- a/pkgs/top-level/release-staging.nix
+++ b/pkgs/top-level/release-staging.nix
@@ -29,9 +29,11 @@ let
 
   inherit (release-lib)
     all
+    linux
     mapTestOn
     ;
 in
 mapTestOn {
   stdenv = all;
+  cargo = linux;
 }
