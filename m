From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deno: turn off auto-update checks via `makeWrapper`
Date: Fri, 25 Jul 2025 06:07:00 +0000
Message-ID: <428242.patch.e5030ff46c2f@nixpkgs.nixlore.dev>
In-Reply-To: <428242@nixpkgs.nixlore.dev>
References: <428242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428242/commits/e5030ff46c2f604969986efae6129fb4bd8d5ea5
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 pkgs/by-name/de/deno/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
index 3bbed1488729..0be6c31798db 100644
--- a/pkgs/by-name/de/deno/package.nix
+++ b/pkgs/by-name/de/deno/package.nix
@@ -8,6 +8,7 @@
   yq,
   protobuf,
   installShellFiles,
+  makeWrapper,
   librusty_v8 ? callPackage ./librusty_v8.nix {
     inherit (callPackage ./fetchers.nix { }) fetchLibrustyV8;
   },
@@ -77,6 +78,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # required by deno_kv crate
     protobuf
     installShellFiles
+    makeWrapper
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ lld ];
 
@@ -205,6 +207,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # Remove non-essential binaries like denort and test_server
     find $out/bin/* -not -name "deno" -delete
 
+    # Turn off update checks
+    wrapProgram $out/bin/deno \
+      --set DENO_NO_UPDATE_CHECK 1
+
     ${lib.optionalString canExecute ''
       installShellCompletion --cmd deno \
         --bash <($out/bin/deno completions bash) \
