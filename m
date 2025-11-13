From: "Raj" <28287009+raj-magesh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Remove executable bit for `redlib.service`
Date: Thu, 13 Nov 2025 18:13:52 +0000
Message-ID: <461322.patch.292c96515eb8@nixpkgs.nixlore.dev>
In-Reply-To: <461322@nixpkgs.nixlore.dev>
References: <461322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461322/commits/292c96515eb8038587029831a41d78d1e828e54f
X-GitHub-Login: raj-magesh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`systemd` constantly throws the following warnings because the `redlib.service` file is copied into the Nix store with executable permissions: `Configuration file /nix/store/<redlib>/lib/systemd/system/redlib.service is marked executable. Please remove executable permission bits. Proceeding anyway.`
---
 pkgs/by-name/re/redlib/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/redlib/package.nix b/pkgs/by-name/re/redlib/package.nix
index 46ece04cacc8..8a05c4f4ee91 100644
--- a/pkgs/by-name/re/redlib/package.nix
+++ b/pkgs/by-name/re/redlib/package.nix
@@ -21,7 +21,7 @@ rustPlatform.buildRustPackage {
   cargoHash = "sha256-L35VSQdIbKGGsBPU2Sj/MoYohy1ZibgZ+7NVa3yNjH8=";
 
   postInstall = ''
-    install -D contrib/redlib.service $out/lib/systemd/system/redlib.service
+    install --mode=444 -D contrib/redlib.service $out/lib/systemd/system/redlib.service
     substituteInPlace $out/lib/systemd/system/redlib.service \
       --replace-fail "/usr/bin/redlib" "$out/bin/redlib"
   '';
