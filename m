From: "Travis A. Everett" <travis.a.everett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bats: work around parallelized test break
Date: Tue, 07 Apr 2026 02:03:22 +0000
Message-ID: <507453.patch.f6c1d2f01345@nixpkgs.nixlore.dev>
In-Reply-To: <507453@nixpkgs.nixlore.dev>
References: <507453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507453/commits/f6c1d2f0134547e30221c4e94f60d3f3fd7cd39b
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

after 411981, make-symlinks-relative hook breaks a parallelization
test: "setup_file is not over parallelized"

Thankfully, the same PR adds dontRewriteSymlinks for disabling it.
---
 pkgs/by-name/ba/bats/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ba/bats/package.nix b/pkgs/by-name/ba/bats/package.nix
index 5396fb6ffa22..dd823e869f49 100644
--- a/pkgs/by-name/ba/bats/package.nix
+++ b/pkgs/by-name/ba/bats/package.nix
@@ -208,6 +208,9 @@ resholve.mkDerivation rec {
     upstream = bats.unresholved.overrideAttrs (old: {
       name = "${bats.name}-tests";
       dontInstall = true; # just need the build directory
+      # after 411981, make-symlinks-relative breaks a parallelization test:
+      # "setup_file is not over parallelized"
+      dontRewriteSymlinks = true;
       nativeInstallCheckInputs = [
         ncurses
         parallel # skips some tests if it can't detect
