From: "Curtis Mitchell" <70792951+curtisjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codex: fix hardcoded bwrap path on NixOS
Date: Tue, 31 Mar 2026 07:31:25 +0000
Message-ID: <505210.patch.5790e27c41a2@nixpkgs.nixlore.dev>
In-Reply-To: <505210@nixpkgs.nixlore.dev>
References: <505210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505210/commits/5790e27c41a25d0d23aeecb54fbc0f5ac2b65ce7
X-GitHub-Login: curtisjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  Patch the Linux bubblewrap path in the packaged Codex sources to use
  the Nix store executable instead of `/usr/bin/bwrap`.

  This avoids the misleading "could not find system bubblewrap" warning on
  NixOS when `bubblewrap` is available through Nix but no FHS path exists.
---
 pkgs/by-name/co/codex/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
index 3cbb31d2466f..8daec5529b3d 100644
--- a/pkgs/by-name/co/codex/package.nix
+++ b/pkgs/by-name/co/codex/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   installShellFiles,
   cargo,
+  bubblewrap,
   clang,
   cmake,
   gitMinimal,
@@ -66,6 +67,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     );
   };
 
+  postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
+    substituteInPlace $(grep -rlF "/usr/bin/bwrap" .) \
+      --replace-fail "/usr/bin/bwrap" "${lib.getExe bubblewrap}"
+  '';
+
   # NOTE: part of the test suite requires access to networking, local shells,
   # apple system configuration, etc. since this is a very fast moving target
   # (for now), with releases happening every other day, constantly figuring out
