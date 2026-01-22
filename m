From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust-bindgen: set pname and version
Date: Thu, 22 Jan 2026 07:21:55 +0000
Message-ID: <482570.patch.2354b677a403@nixpkgs.nixlore.dev>
In-Reply-To: <482570@nixpkgs.nixlore.dev>
References: <482570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482570/commits/2354b677a4033b9a582e5ad1896b22a8c63a7a6e
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/bindgen/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/rust/bindgen/default.nix b/pkgs/development/tools/rust/bindgen/default.nix
index 734d31aba2d3..c7989b5bc6a8 100644
--- a/pkgs/development/tools/rust/bindgen/default.nix
+++ b/pkgs/development/tools/rust/bindgen/default.nix
@@ -12,6 +12,8 @@ let
       {
         #for substituteAll
         inherit bash;
+        pname = "rust-bindgen";
+        inherit (rust-bindgen-unwrapped) version;
         unwrapped = rust-bindgen-unwrapped;
         meta = rust-bindgen-unwrapped.meta // {
           longDescription = rust-bindgen-unwrapped.meta.longDescription + ''
