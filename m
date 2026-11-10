From: "Sergei Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.fff-nvim: add libgit2 to buildInputs
Date: Tue, 10 Nov 2026 15:11:48 +0000
Message-ID: <586174.patch.f7f622771e92@nixpkgs.nixlore.dev>
In-Reply-To: <586174@nixpkgs.nixlore.dev>
References: <586174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586174/commits/f7f622771e921115378ebbe4613cd61a3ffdfa9c
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fff-nvim-lib fails to build with exit code 101:
> The environment variable `LIBGIT2_NO_VENDOR` has been set but no compatible system libgit2 could be found.
> The build is now aborting.

When fff-nvim was bumped to 0.11.0 in #576073, the PR's base commit did
not yet include #537108 (which exported `LIBGIT2_NO_VENDOR="1"` in
`cargo-setup-hook.sh`). As a result, libgit2-sys silently fell back to
compiling its bundled C sources, allowing the build to pass CI unnoticed.

Now that `LIBGIT2_NO_VENDOR="1"` is active across nixpkgs, libgit2-sys
requires a system libgit2 provided via pkg-config.

Add libgit2 to the derivation inputs and to fff-nvim-lib.buildInputs to
satisfy the dependency.
---
 .../editors/vim/plugins/non-generated/fff-nvim/default.nix      | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/fff-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/fff-nvim/default.nix
index 4f18894f7fbf..87fea32b588c 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/fff-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/fff-nvim/default.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   rustPlatform,
   nix-update-script,
+  libgit2,
   openssl,
   perl,
   zig_0_16,
@@ -62,6 +63,7 @@ let
     '';
 
     buildInputs = [
+      libgit2
       openssl
     ];
 
