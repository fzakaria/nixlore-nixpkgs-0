From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust-bindgen: fix for structuredAttrs
Date: Wed, 24 Dec 2025 22:29:20 +0000
Message-ID: <473943.patch.978949a3c87c@nixpkgs.nixlore.dev>
In-Reply-To: <473943@nixpkgs.nixlore.dev>
References: <473943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473943/commits/978949a3c87cb89f1bad4f78aa4548a685878cea
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/bindgen/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/rust/bindgen/default.nix b/pkgs/development/tools/rust/bindgen/default.nix
index c7989b5bc6a8..393b89a4acb4 100644
--- a/pkgs/development/tools/rust/bindgen/default.nix
+++ b/pkgs/development/tools/rust/bindgen/default.nix
@@ -10,11 +10,8 @@ let
   self =
     runCommand "rust-bindgen-${rust-bindgen-unwrapped.version}"
       {
-        #for substituteAll
-        inherit bash;
         pname = "rust-bindgen";
         inherit (rust-bindgen-unwrapped) version;
-        unwrapped = rust-bindgen-unwrapped;
         meta = rust-bindgen-unwrapped.meta // {
           longDescription = rust-bindgen-unwrapped.meta.longDescription + ''
             This version of bindgen is wrapped with the required compiler flags
@@ -46,9 +43,13 @@ let
       # if you modify the logic to find the right clang flags, also modify rustPlatform.bindgenHook
       ''
         mkdir -p $out/bin
-        export cincludes="$(< ${clang}/nix-support/cc-cflags) $(< ${clang}/nix-support/libc-cflags)"
-        export cxxincludes="$(< ${clang}/nix-support/libcxx-cxxflags)"
-        substituteAll ${./wrapper.sh} $out/bin/bindgen
+        cincludes="$(< ${clang}/nix-support/cc-cflags) $(< ${clang}/nix-support/libc-cflags)"
+        cxxincludes="$(< ${clang}/nix-support/libcxx-cxxflags)"
+        substitute ${./wrapper.sh} $out/bin/bindgen \
+          --replace-fail "@bash@" "${bash}" \
+          --replace-fail "@cxxincludes@" "$cxxincludes" \
+          --replace-fail "@cincludes@" "$cincludes" \
+          --replace-fail "@unwrapped@" "${rust-bindgen-unwrapped}"
         chmod +x $out/bin/bindgen
       '';
 in
