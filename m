From: "Nikita Wootten" <me@nikita.computer>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] poutine: 0.15.2 -> 1.0.4
Date: Mon, 10 Nov 2025 02:37:49 +0000
Message-ID: <460230.patch.ced3c3fda934@nixpkgs.nixlore.dev>
In-Reply-To: <460230@nixpkgs.nixlore.dev>
References: <460230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460230/commits/ced3c3fda934afc01a4ee8b6826d48ef561b23a4
X-GitHub-Login: nikitawootten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/poutine/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/po/poutine/package.nix b/pkgs/by-name/po/poutine/package.nix
index b41951ad7671..d6de3256a338 100644
--- a/pkgs/by-name/po/poutine/package.nix
+++ b/pkgs/by-name/po/poutine/package.nix
@@ -8,22 +8,25 @@
 
 buildGoModule rec {
   pname = "poutine";
-  version = "0.15.2";
+  version = "1.0.4";
 
   src = fetchFromGitHub {
     owner = "boostsecurityio";
     repo = "poutine";
     tag = "v${version}";
-    hash = "sha256-YBoGsexYT2/lAWEajMVa/xNRBv1R1i0hB6pTAlk43E0=";
+    hash = "sha256-Rk4Fd/h83NKIVlz/QXOSLnCKfxfKFXUfvUF5FSjomQY=";
   };
 
-  vendorHash = "sha256-CZLzIGu6jj4JXmKJaWmyeRvcRNjBYecblW47kcsg5Nw=";
+  vendorHash = "sha256-qp3Ko+01kk9AH0oCT2Si/si+74gT5KFtPFslwih/IBE=";
 
   ldflags = [
     "-s"
     "-w"
   ];
 
+  # "dagger" directory contains its own go module, which should be excluded from the build
+  excludedPackages = [ "dagger" ];
+
   nativeBuildInputs = [ installShellFiles ];
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
@@ -40,6 +43,5 @@ buildGoModule rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "poutine";
-    broken = stdenv.hostPlatform.isDarwin;
   };
 }
