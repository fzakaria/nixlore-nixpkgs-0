From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvrh: no go version substitution in go.mod
Date: Thu, 14 Aug 2025 01:46:33 +0000
Message-ID: <433531.patch.490a96b16b74@nixpkgs.nixlore.dev>
In-Reply-To: <433531@nixpkgs.nixlore.dev>
References: <433531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433531/commits/490a96b16b745c784d212c13ac05ec40ed9eea80
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nv/nvrh/package.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/by-name/nv/nvrh/package.nix b/pkgs/by-name/nv/nvrh/package.nix
index 3c633bcb8e3f..cc731edd50d3 100644
--- a/pkgs/by-name/nv/nvrh/package.nix
+++ b/pkgs/by-name/nv/nvrh/package.nix
@@ -17,17 +17,12 @@ buildGoModule (finalAttrs: {
     hash = "sha256-9pWeoFah8bxbngqETgi8uGbvUqKUhdiRHmOuxpPmJNs=";
   };
 
-  postPatch = ''
-    substituteInPlace go.mod \
-      --replace-fail "go 1.23.1" "go 1.22.7"
-  '';
+  vendorHash = "sha256-DuGMlRdVUMKwghPQjVP3A+epnsA5a15jl84Y8LTPkTM=";
 
   preBuild = ''
     cp manifest.json src/
   '';
 
-  vendorHash = "sha256-DuGMlRdVUMKwghPQjVP3A+epnsA5a15jl84Y8LTPkTM=";
-
   ldflags = [
     "-s"
     "-w"
