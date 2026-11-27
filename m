From: "MaxCan-Code" <35848843+MaxCan-Code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] ngn-k: fix build with glibc 2.44
Date: Fri, 27 Nov 2026 17:33:18 +0000
Message-ID: <594272.patch.da7a591fb081@nixpkgs.nixlore.dev>
In-Reply-To: <594272@nixpkgs.nixlore.dev>
References: <594272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594272/commits/da7a591fb081248f37b9c3be18b498705747dac6
X-GitHub-Login: MaxCan-Code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream compiles with -Werror -Wfatal-errors. glibc >= 2.44 declares
strchr with a const-preserving prototype, so the strchrnul fallback in
0.c (`C*p=strchr(s,v)` on a const char*) now fails with
-Werror=discarded-qualifiers. Demote that one diagnostic instead of
patching the source so that overriding src keeps working.

Fixes the failure that motivated e82ce26603da ("ngn-k: drop"):
https://hydra.nixos.org/build/344170285

Assisted-by: Claude Code (Claude Fable 5.1)
---
 pkgs/by-name/ng/ngn-k/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ng/ngn-k/package.nix b/pkgs/by-name/ng/ngn-k/package.nix
index 92ab2e867624..f09b5803f034 100644
--- a/pkgs/by-name/ng/ngn-k/package.nix
+++ b/pkgs/by-name/ng/ngn-k/package.nix
@@ -28,6 +28,8 @@ stdenv.mkDerivation {
     done
   '';
 
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=discarded-qualifiers";
+
   makeFlags = [ "-e" ];
   buildFlags = [
     "k"
