From: "Marcel Manz" <coding@marcel.cool>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pi-coding-agent: pin jiti cache to a persistent directory
Date: Sat, 01 Aug 2026 20:48:46 +0000
Message-ID: <548202.patch.310ba7a45cd0@nixpkgs.nixlore.dev>
In-Reply-To: <548202@nixpkgs.nixlore.dev>
References: <548202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548202/commits/310ba7a45cd0d963dc1b441cdbe016fa0246aeb3
X-GitHub-Login: marcelmanz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pi-coding-agent/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/pi/pi-coding-agent/package.nix b/pkgs/by-name/pi/pi-coding-agent/package.nix
index 29250a74b1a9..eba7611d7ce7 100644
--- a/pkgs/by-name/pi/pi-coding-agent/package.nix
+++ b/pkgs/by-name/pi/pi-coding-agent/package.nix
@@ -51,6 +51,14 @@ buildNpmPackage (finalAttrs: {
     makeBinaryWrapper
   ];
 
+  # We pin jiti's transpile cache to a persistent dir.
+  # The default tmpdir() that jiti uses is wiped by nix shell on each session
+  # resulting in a cold recompile each time.
+  postPatch = ''
+    substituteInPlace packages/coding-agent/src/core/extensions/loader.ts \
+      --replace-fail 'moduleCache: false,' 'moduleCache: false, fsCache: path.join(process.env.XDG_CACHE_HOME || path.join(process.env.HOME || "", ".cache"), "pi", "jiti"),'
+  '';
+
   # Build workspace dependencies in order, then the coding-agent, using the
   # model catalog supplied via modelData instead of fetching it during build.
   buildPhase = ''
