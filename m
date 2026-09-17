From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] octaveFull: avoid a XDG_RUNTIME_DIR check phase warning
Date: Thu, 17 Sep 2026 12:05:49 +0000
Message-ID: <564194.patch.129491e117a4@nixpkgs.nixlore.dev>
In-Reply-To: <564194@nixpkgs.nixlore.dev>
References: <564194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564194/commits/129491e117a452a538b67eae6cb77fe60a5d159a
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/octave/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/interpreters/octave/default.nix b/pkgs/development/interpreters/octave/default.nix
index a34c92e68320..2193523fcd22 100644
--- a/pkgs/development/interpreters/octave/default.nix
+++ b/pkgs/development/interpreters/octave/default.nix
@@ -180,6 +180,14 @@ stdenv.mkDerivation (finalAttrs: {
     writableTmpDirAsHomeHook
   ];
 
+  # When built with Qt support, Qt's platform integration probes Wayland at
+  # startup, which gives a harmless, but slightly spamming error:
+  #
+  #   XDG_RUNTIME_DIR is invalid or not set in the environment
+  preCheck = lib.optionalString enableQt ''
+    export XDG_RUNTIME_DIR=$TMPDIR
+  '';
+
   enableParallelBuilding = true;
 
   env = {
