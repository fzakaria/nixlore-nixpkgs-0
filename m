From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luarocks: use Lua 5.5 by default
Date: Fri, 16 Oct 2026 00:25:07 +0000
Message-ID: <574651.patch.36b8ce6b3b9f@nixpkgs.nixlore.dev>
In-Reply-To: <574651@nixpkgs.nixlore.dev>
References: <574651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574651/commits/36b8ce6b3b9f9bfe233d5cf9f6f8e04574acffa6
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build and install rocks for Lua 5.5 with the ordinary top-level command.
Keep older versioned commands available and leave the independent
Lua 5.2 package generator unchanged.

Assisted-by: Codex (GPT-6.1-Sol)
---
 doc/release-notes/rl-2611.section.md | 3 +++
 pkgs/top-level/all-packages.nix      | 2 +-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 428205306995..6cfd590831e0 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -252,6 +252,9 @@
   against the new `libsecretspec` library and pkg-config module. The separate
   `libsecretspec-resolver` package provides a C client for `secretspec serve`.
 
+- The top-level `luarocks` package now builds and installs rocks for Lua 5.5 by default instead of Lua 5.2.
+  Use `lua52Packages.luarocks` to keep targeting Lua 5.2.
+
 - `lua`, `lua5` and `luaPackages` are now aliases.
   Packages in Nixpkgs that used them now depend on `lua5_2_compat` or `lua52Packages` directly, so overriding `lua`, `lua5` or `luaPackages` in an overlay no longer changes which Lua they are built with.
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5e17c94ab66c..950e31612347 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4361,7 +4361,7 @@ with pkgs;
 
   luajit = if stdenv.hostPlatform.isRiscV64 then luajit_openresty else luajit_2_1;
 
-  luarocks = lua52Packages.luarocks;
+  luarocks = lua55Packages.luarocks;
   luarocks-nix = lua52Packages.luarocks-nix;
 
   ### END OF LUA
