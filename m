From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] equibop: don't copy arrpc into app.asar
Date: Sun, 08 Nov 2026 19:24:38 +0000
Message-ID: <585064.patch.fe085d6bc366@nixpkgs.nixlore.dev>
In-Reply-To: <585064@nixpkgs.nixlore.dev>
References: <585064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585064/commits/fe085d6bc3660dc5afd6d12328d7808b9ced9307
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Completely unused since it grabs the arrpc binary from the resources dir
instead. This saves ~120MB of size which is quite substantial, since
arrpc is a bun-compiled binary.
---
 pkgs/by-name/eq/equibop/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/eq/equibop/package.nix b/pkgs/by-name/eq/equibop/package.nix
index d7f4850a17e0..bbe86d430c92 100644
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
