From: "r33drichards" <57335981+r33drichards@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbclPackages.zeromq: fix missing native dependency
Date: Sat, 14 Nov 2026 03:50:16 +0000
Message-ID: <587951.patch.f7ff1d55bc2c@nixpkgs.nixlore.dev>
In-Reply-To: <587951@nixpkgs.nixlore.dev>
References: <587951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587951/commits/f7ff1d55bc2ccc70bd3f0cdf3a29e2309e19909d
X-GitHub-Login: r33drichards
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Provide the ZeroMQ headers for CFFI grovelling and the shared library for loading the Lisp system.

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/development/lisp-modules/ql.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/lisp-modules/ql.nix b/pkgs/development/lisp-modules/ql.nix
index 1b29065a45e2..966a7cae6167 100644
--- a/pkgs/development/lisp-modules/ql.nix
+++ b/pkgs/development/lisp-modules/ql.nix
@@ -236,6 +236,10 @@ let
       md5 = super.md5.overrideLispAttrs (o: {
         lispLibs = [ super.flexi-streams ];
       });
+      zeromq = super.zeromq.overrideLispAttrs (o: {
+        nativeBuildInputs = [ pkgs.zeromq ];
+        nativeLibs = [ pkgs.zeromq ];
+      });
       pzmq = super.pzmq.overrideLispAttrs (o: {
         nativeBuildInputs = [ pkgs.zeromq ];
         nativeLibs = [ pkgs.zeromq ];
