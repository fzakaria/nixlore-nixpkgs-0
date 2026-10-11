From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 87/93] linux: don't fail if sourceRoot is already source
Date: Sun, 11 Oct 2026 14:00:38 +0000
Message-ID: <572819.patch.26d6a204e581@nixpkgs.nixlore.dev>
In-Reply-To: <572819@nixpkgs.nixlore.dev>
References: <572819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572819/commits/26d6a204e581f0daaa8d4d4291e9a0e8679b09e2
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the source is a fetchFromGitHub or a flake input, the sourceRoot
will already be "source", and postUnpack will try to move it inside
itself.

Co-authored-by: Tom Hubrecht <tom@hubrecht.ovh>
---
 pkgs/os-specific/linux/kernel/build.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/build.nix b/pkgs/os-specific/linux/kernel/build.nix
index f9db4974c5d4..892d58b439cf 100644
--- a/pkgs/os-specific/linux/kernel/build.nix
+++ b/pkgs/os-specific/linux/kernel/build.nix
@@ -365,7 +365,7 @@ lib.makeOverridable (
     '';
 
     postUnpack = ''
-      mv "$sourceRoot" source
+      mv -Tn "$sourceRoot" source
       sourceRoot=source
     '';
 
