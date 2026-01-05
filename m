From: "Alex Ionescu" <github@ionescu.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lla: fix build with gcc15
Date: Mon, 05 Jan 2026 18:21:35 +0000
Message-ID: <477232.patch.1f7bb18b6906@nixpkgs.nixlore.dev>
In-Reply-To: <477232@nixpkgs.nixlore.dev>
References: <477232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477232/commits/1f7bb18b6906e5104ea38094051b4aedbf3e29bd
X-GitHub-Login: aionescu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ll/lla/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ll/lla/package.nix b/pkgs/by-name/ll/lla/package.nix
index 52eebe83fa9f..cad702feca59 100644
--- a/pkgs/by-name/ll/lla/package.nix
+++ b/pkgs/by-name/ll/lla/package.nix
@@ -30,6 +30,9 @@ rustPlatform.buildRustPackage {
 
   cargoBuildFlags = [ "--workspace" ];
 
+  # Fixes build with GCC 15.
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
   # TODO: Upstream also provides Elvish and PowerShell completions,
   # but `installShellCompletion` only has support for Bash, Zsh and Fish at the moment.
   postInstall = ''
