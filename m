From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vid-stab: enable strictDeps, enable structuredAttrs
Date: Thu, 26 Nov 2026 18:26:08 +0000
Message-ID: <593753.patch.dd5546077bc9@nixpkgs.nixlore.dev>
In-Reply-To: <593753@nixpkgs.nixlore.dev>
References: <593753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593753/commits/dd5546077bc920d39d7a3b920dc8a3865c8520fd
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/vid-stab/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/vid-stab/default.nix b/pkgs/development/libraries/vid-stab/default.nix
index c79335bda27e..7e51c680b231 100644
--- a/pkgs/development/libraries/vid-stab/default.nix
+++ b/pkgs/development/libraries/vid-stab/default.nix
@@ -21,6 +21,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   propagatedBuildInputs = lib.optionals stdenv.cc.isClang [ openmp ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   meta = {
     description = "Video stabilization library";
     homepage = "http://public.hronopik.de/vid.stab/";
