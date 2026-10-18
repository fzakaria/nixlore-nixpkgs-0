From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] libsecret: simplify condition to enable `test_setup` meson feature
Date: Sun, 18 Oct 2026 05:20:29 +0000
Message-ID: <575490.patch.735a23cf5624@nixpkgs.nixlore.dev>
In-Reply-To: <575490@nixpkgs.nixlore.dev>
References: <575490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575490/commits/735a23cf5624bd29a664baf4f17bb74a58ebbd2d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous way of writing this avoided rebuilds on `*-linux` for
`staging-next-26.05` in [1].

[1] https://github.com/NixOS/nixpkgs/pull/570906

Not-cherry-picked-because: Change has yet to reach unstable via #559510
---
 pkgs/by-name/li/libsecret/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libsecret/package.nix b/pkgs/by-name/li/libsecret/package.nix
index 9046c437b160..1cb0991b622a 100644
--- a/pkgs/by-name/li/libsecret/package.nix
+++ b/pkgs/by-name/li/libsecret/package.nix
@@ -128,10 +128,8 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonBool "gtk_doc" withIntrospection)
     (lib.mesonBool "tpm2" withTpm2Tss)
     (lib.mesonOption "bashcompdir" "share/bash-completion/completions")
-  ]
-  # interactive test environment relies on dbus-run-session
-  ++ lib.optionals (!finalAttrs.finalPackage.doCheck) [
-    (lib.mesonEnable "test_setup" false)
+    # interactive test environment relies on dbus-run-session
+    (lib.mesonEnable "test_setup" finalAttrs.finalPackage.doCheck)
   ];
 
   doCheck = stdenv.hostPlatform.isLinux && withIntrospection;
