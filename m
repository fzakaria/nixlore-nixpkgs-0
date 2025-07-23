From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustfmt: fix on x86_64-darwin
Date: Wed, 23 Jul 2025 09:44:28 +0000
Message-ID: <427702.patch.5294e58048b0@nixpkgs.nixlore.dev>
In-Reply-To: <427702@nixpkgs.nixlore.dev>
References: <427702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427702/commits/5294e58048b04fbf7c9633f9a0b09e5dea1d05a1
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/rustfmt.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/compilers/rust/rustfmt.nix b/pkgs/development/compilers/rust/rustfmt.nix
index 1c18c7afc303..87e2964aa69d 100644
--- a/pkgs/development/compilers/rust/rustfmt.nix
+++ b/pkgs/development/compilers/rust/rustfmt.nix
@@ -46,6 +46,13 @@ rustPlatform.buildRustPackage {
   CFG_RELEASE = rustc.version;
   CFG_RELEASE_CHANNEL = if asNightly then "nightly" else "stable";
 
+  env = lib.optionalAttrs (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) {
+    # error: install_name_tool: changing install names or rpaths can't be redone for: /nix/store/.../bin/rustfmt
+    # (for architecture x86_64) because larger updated load commands do not fit (the program must
+    # be relinked, and you may need to use -headerpad or -headerpad_max_install_names)
+    NIX_LDFLAGS = "-headerpad_max_install_names";
+  };
+
   postInstall = ''
     wrapProgram $out/bin/cargo-fmt \
       --suffix PATH : ${lib.makeBinPath [ cargo ]}
