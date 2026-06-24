From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] default-crate-overrides: yeslogic-fontconfig-sys: init
Date: Wed, 24 Jun 2026 06:28:00 +0000
Message-ID: <534829.patch.497cb44b387f@nixpkgs.nixlore.dev>
In-Reply-To: <534829@nixpkgs.nixlore.dev>
References: <534829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534829/commits/497cb44b387f2ea36123ed5b8590440008cb06f0
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This crate requires fontconfig, and pkg-config to locate it.

As noted by some other NixOS users upstream in
https://github.com/yeslogic/fontconfig-rs/issues/43
---
 pkgs/build-support/rust/default-crate-overrides.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/build-support/rust/default-crate-overrides.nix b/pkgs/build-support/rust/default-crate-overrides.nix
index c28fe180c3e2..b28afd4c9a31 100644
--- a/pkgs/build-support/rust/default-crate-overrides.nix
+++ b/pkgs/build-support/rust/default-crate-overrides.nix
@@ -367,6 +367,11 @@
     ];
   };
 
+  yeslogic-fontconfig-sys = attrs: {
+    nativeBuildInputs = [ pkg-config ];
+    buildInputs = [ fontconfig ];
+  };
+
   soup3-sys = attrs: {
     nativeBuildInputs = [ pkg-config ];
     buildInputs = [ libsoup_3 ];
