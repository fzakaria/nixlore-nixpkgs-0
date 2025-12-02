From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] beets-minimal: Allow to override any argument
Date: Tue, 02 Dec 2025 08:47:25 +0000
Message-ID: <467057.patch.6b1d5b4ad8d6@nixpkgs.nixlore.dev>
In-Reply-To: <467057@nixpkgs.nixlore.dev>
References: <467057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467057/commits/6b1d5b4ad8d6b4f21a56e20c1154d2f07393b1f1
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beets-minimal/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/be/beets-minimal/package.nix b/pkgs/by-name/be/beets-minimal/package.nix
index de0125445743..a4087bd7449f 100644
--- a/pkgs/by-name/be/beets-minimal/package.nix
+++ b/pkgs/by-name/be/beets-minimal/package.nix
@@ -1,5 +1,8 @@
 {
-  python3,
-}:
+  python3Packages,
+  ...
+}@args:
 
-python3.pkgs.toPythonApplication python3.pkgs.beets-minimal
+python3Packages.toPythonApplication (
+  python3Packages.beets-minimal.override (builtins.removeAttrs args [ "python3Packages" ])
+)
