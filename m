From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libsecret: fix build on darwin
Date: Tue, 06 Oct 2026 14:30:15 +0000
Message-ID: <570906.patch.ffa81dc41421@nixpkgs.nixlore.dev>
In-Reply-To: <570906@nixpkgs.nixlore.dev>
References: <570906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570906/commits/ffa81dc41421b99fd28514d9d836d2bf626b310e
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsecret/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/libsecret/package.nix b/pkgs/by-name/li/libsecret/package.nix
index ebaba034861d..9046c437b160 100644
--- a/pkgs/by-name/li/libsecret/package.nix
+++ b/pkgs/by-name/li/libsecret/package.nix
@@ -128,6 +128,10 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonBool "gtk_doc" withIntrospection)
     (lib.mesonBool "tpm2" withTpm2Tss)
     (lib.mesonOption "bashcompdir" "share/bash-completion/completions")
+  ]
+  # interactive test environment relies on dbus-run-session
+  ++ lib.optionals (!finalAttrs.finalPackage.doCheck) [
+    (lib.mesonEnable "test_setup" false)
   ];
 
   doCheck = stdenv.hostPlatform.isLinux && withIntrospection;
