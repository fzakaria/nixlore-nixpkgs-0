From: "hectorgray" <194114763+hectorgray@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] positron-bin: make `libsecret` available at runtime
Date: Thu, 08 Oct 2026 07:03:06 +0000
Message-ID: <571625.patch.08c9331a8815@nixpkgs.nixlore.dev>
In-Reply-To: <571625@nixpkgs.nixlore.dev>
References: <571625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571625/commits/08c9331a8815fbb1c3030e4a650538cafc8ea9ef
X-GitHub-Login: hectorgray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/positron-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/positron-bin/package.nix b/pkgs/by-name/po/positron-bin/package.nix
index 52bb3509aafe..d121f8d4cae1 100644
--- a/pkgs/by-name/po/positron-bin/package.nix
+++ b/pkgs/by-name/po/positron-bin/package.nix
@@ -94,8 +94,8 @@ stdenv.mkDerivation {
     ];
 
   runtimeDependencies = lib.optionals stdenv.hostPlatform.isLinux [
-    # Needed to fix the "Zygote could not fork" error.
-    (lib.getLib systemdLibs)
+    (lib.getLib systemdLibs) # Needed to fix the "Zygote could not fork" error.
+    (lib.getLib libsecret) # Undeclared `dlopen`, buildInputs can't see it.
   ];
 
   installPhase =
