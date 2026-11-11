From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] equibop: don't copy arrpc into app.asar
Date: Wed, 11 Nov 2026 09:15:24 +0000
Message-ID: <586630.patch.89b8986f97aa@nixpkgs.nixlore.dev>
In-Reply-To: <586630@nixpkgs.nixlore.dev>
References: <586630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586630/commits/89b8986f97aa3a5e9bf2b28a822ff4a06b6ebf66
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Completely unused since it grabs the arrpc binary from the resources dir
instead. This saves ~120MB of size which is quite substantial, since
arrpc is a bun-compiled binary.

(cherry picked from commit fe085d6bc3660dc5afd6d12328d7808b9ced9307)
---
 pkgs/by-name/eq/equibop/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/eq/equibop/package.nix b/pkgs/by-name/eq/equibop/package.nix
index 19b7a58fbc35..f912390eb896 100644
--- a/pkgs/by-name/eq/equibop/package.nix
+++ b/pkgs/by-name/eq/equibop/package.nix
@@ -42,6 +42,10 @@ stdenv.mkDerivation (finalAttrs: {
     # disable auto update for bun
     substituteInPlace scripts/build/compileArrpc.mts \
       --replace-fail -baseline ""
+
+    # Don't copy arrpc into app.asar
+    substituteInPlace package.json \
+      --replace-fail '"static",' '"static", "!static/dist/arrpc*",'
   '';
 
   node-modules = callPackage ./node-modules.nix { equibop = finalAttrs.finalPackage; }; # helps when the parent package is overidden
