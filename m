From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zig.fetchDeps: `__structuredAttrs` & `strictDeps`
Date: Sat, 14 Nov 2026 17:07:45 +0000
Message-ID: <588277.patch.62121647ce54@nixpkgs.nixlore.dev>
In-Reply-To: <588277@nixpkgs.nixlore.dev>
References: <588277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588277/commits/62121647ce545b0668ffdffc2636243660fe96bb
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/zig/fetcher.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/zig/fetcher.nix b/pkgs/development/compilers/zig/fetcher.nix
index 9624d5a8b13a..24745be1884e 100644
--- a/pkgs/development/compilers/zig/fetcher.nix
+++ b/pkgs/development/compilers/zig/fetcher.nix
@@ -14,6 +14,8 @@
 runCommand "${name}-zig-deps"
   {
     inherit src fetchAll;
+    __structuredAttrs = true;
+    strictDeps = true;
 
     nativeBuildInputs = [ zig ];
 
