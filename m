From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] armagetronad: fix build failure for armagetronad."0.4"
Date: Tue, 07 Apr 2026 16:13:51 +0000
Message-ID: <507645.patch.422503a67b7c@nixpkgs.nixlore.dev>
In-Reply-To: <507645@nixpkgs.nixlore.dev>
References: <507645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507645/commits/422503a67b7c8048568afc89fca6f72a2eb02523
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/armagetronad/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ar/armagetronad/package.nix b/pkgs/by-name/ar/armagetronad/package.nix
index fdbd59665d68..1b54395c93b2 100644
--- a/pkgs/by-name/ar/armagetronad/package.nix
+++ b/pkgs/by-name/ar/armagetronad/package.nix
@@ -93,6 +93,12 @@ let
             SDL2_mixer
           ];
           extraNativeBuildInputs = [ bison ];
+          # `label()` was removed in protobuf 34
+          # <https://github.com/protocolbuffers/protobuf/commit/b76faa921fdd244f374c7be0bddd4050fc42c292>
+          postPatch = ''
+            substituteInPlace src/network/nProtoBuf.cpp \
+              --replace-fail 'field->label() == FieldDescriptor::LABEL_REPEATED' 'field->is_repeated()'
+          '';
         };
 
       # https://gitlab.com/armagetronad/armagetronad/-/commits/hack-0.2.8-sty+ct+ap/?ref_type=heads
@@ -145,6 +151,8 @@ let
       pname = mainProgram;
       inherit (resolvedParams) version src;
 
+      postPatch = resolvedParams.postPatch or "";
+
       # Build works fine; install has a race.
       enableParallelBuilding = true;
       enableParallelInstalling = false;
