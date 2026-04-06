From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] alfis: fix `Failed to load ayatana-appindicator3 or appindicator3 dynamic library`
Date: Mon, 06 Apr 2026 07:14:09 +0000
Message-ID: <507193.patch.b364f8fe9b61@nixpkgs.nixlore.dev>
In-Reply-To: <507193@nixpkgs.nixlore.dev>
References: <507193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507193/commits/b364f8fe9b615505489282ceaadbbebdd41f445e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alfis/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/al/alfis/package.nix b/pkgs/by-name/al/alfis/package.nix
index ed3fcaa29445..7f8352c146be 100644
--- a/pkgs/by-name/al/alfis/package.nix
+++ b/pkgs/by-name/al/alfis/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   pkg-config,
   makeWrapper,
+  libayatana-appindicator,
   webkitgtk_4_1,
   xdotool,
   zenity,
@@ -43,6 +44,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=dns::client::tests::test_udp_client"
   ];
 
+  postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
+    substituteInPlace $cargoDepsCopy/*/libappindicator-sys-*/src/lib.rs \
+      --replace-fail "libayatana-appindicator3.so.1" "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1"
+  '';
+
   postInstall = lib.optionalString (withGui && stdenv.hostPlatform.isLinux) ''
     wrapProgram $out/bin/alfis \
       --prefix PATH : ${lib.makeBinPath [ zenity ]}
