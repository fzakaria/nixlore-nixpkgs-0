From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] knock: unbreak
Date: Tue, 30 Jun 2026 20:14:55 +0000
Message-ID: <537172.patch.8ab77713f4ab@nixpkgs.nixlore.dev>
In-Reply-To: <537172@nixpkgs.nixlore.dev>
References: <537172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537172/commits/8ab77713f4ab59663aa8e4b3f96241f43ff9189d
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kn/knock/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/kn/knock/package.nix b/pkgs/by-name/kn/knock/package.nix
index 84badec6cbcf..adbb3a30a1cb 100644
--- a/pkgs/by-name/kn/knock/package.nix
+++ b/pkgs/by-name/kn/knock/package.nix
@@ -15,9 +15,14 @@ buildGoModule (finalAttrs: {
     owner = "nat-418";
     repo = "knock";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-K+L4F4bTERQSqISAmfyps/U5GJ2N0FdJ3RmpiUmt4uA=";
+    hash = "sha256-Iqx/UBZlsO8qxXpiZ/m61ojvfepodwUoWaP2Q9uh648=";
   };
 
+  # devendor go modules
+  prePatch = ''
+    rm -rf vendor/
+  '';
+
   vendorHash = "sha256-wkSXdIgfkHbVJYsgm/hLAeKA9geof92U3mzSzt7eJE8=";
 
   outputs = [
