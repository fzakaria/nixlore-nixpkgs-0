From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php: move env variable into env for structuredAttrs
Date: Mon, 25 May 2026 13:49:32 +0000
Message-ID: <524025.patch.dc7d0407b777@nixpkgs.nixlore.dev>
In-Reply-To: <524025@nixpkgs.nixlore.dev>
References: <524025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524025/commits/dc7d0407b777b1165fad3cb754a2f0a771eba2be
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/php/generic.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
index 4b5136bfbd03..7e37b0dab5bd 100644
--- a/pkgs/development/interpreters/php/generic.nix
+++ b/pkgs/development/interpreters/php/generic.nix
@@ -255,8 +255,10 @@ let
             ++ lib.optional systemdSupport systemdLibs
             ++ lib.optional valgrindSupport valgrind;
 
-          CXXFLAGS = lib.optionalString stdenv.cc.isClang "-std=c++11";
-          SKIP_PERF_SENSITIVE = 1;
+          env = {
+            CXXFLAGS = lib.optionalString stdenv.cc.isClang "-std=c++11";
+            SKIP_PERF_SENSITIVE = 1;
+          };
 
           configureFlags =
             # Disable all extensions
