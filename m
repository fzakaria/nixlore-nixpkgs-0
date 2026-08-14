From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] publii: mark as insecure due to EOL vendored Electron version
Date: Fri, 14 Aug 2026 19:53:46 +0000
Message-ID: <552746.patch.42bc29621331@nixpkgs.nixlore.dev>
In-Reply-To: <552746@nixpkgs.nixlore.dev>
References: <552746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552746/commits/42bc29621331e96b23f922f02e83ee1262c96f94
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/publii/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/pu/publii/package.nix b/pkgs/by-name/pu/publii/package.nix
index 7207b24a235e..96e6307338d1 100644
--- a/pkgs/by-name/pu/publii/package.nix
+++ b/pkgs/by-name/pu/publii/package.nix
@@ -105,6 +105,10 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Only;
     maintainers = [
     ];
+    # https://github.com/GetPublii/Publii/blob/b84444700eee742d1cd5631c2c4ca5d38efcb8db/package.json#L46
+    knownVulnerabilities = [
+      "Electron version 37 is EOL"
+    ];
     platforms = [ "x86_64-linux" ];
   };
 })
