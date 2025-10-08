From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] msedit: fix build on x86_64-darwin
Date: Wed, 08 Oct 2025 06:54:15 +0000
Message-ID: <449790.patch.71c96469496a@nixpkgs.nixlore.dev>
In-Reply-To: <449790@nixpkgs.nixlore.dev>
References: <449790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449790/commits/71c96469496ad65d19a6b09d16682aa1b66511b4
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ms/msedit/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ms/msedit/package.nix b/pkgs/by-name/ms/msedit/package.nix
index fc5bbd7db4a3..5adf22f31f94 100644
--- a/pkgs/by-name/ms/msedit/package.nix
+++ b/pkgs/by-name/ms/msedit/package.nix
@@ -22,6 +22,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # Requires nightly features
   env.RUSTC_BOOTSTRAP = 1;
 
+  # Without -headerpad, the following error occurs on x86_64-darwin
+  # error: install_name_tool: changing install names or rpaths can't be redone for: ... because larger updated load commands do not fit (the program must be relinked, and you may need to use -headerpad or -headerpad_max_install_names)
+  NIX_LDFLAGS = lib.optionals (with stdenv.hostPlatform; isDarwin && isx86_64) [
+    "-headerpad_max_install_names"
+  ];
+
   buildInputs = [
     icu
   ];
