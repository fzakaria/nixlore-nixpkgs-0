From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] beekeeper-studio: mark as insecure due to EOL vendored Electron
Date: Fri, 14 Aug 2026 19:53:50 +0000
Message-ID: <552746.patch.85f31d2d1895@nixpkgs.nixlore.dev>
In-Reply-To: <552746@nixpkgs.nixlore.dev>
References: <552746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552746/commits/85f31d2d1895a71aff6ad6f27c1e0b24889c8bb8
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beekeeper-studio/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/be/beekeeper-studio/package.nix b/pkgs/by-name/be/beekeeper-studio/package.nix
index 92adbc36c79e..d9504bce7523 100644
--- a/pkgs/by-name/be/beekeeper-studio/package.nix
+++ b/pkgs/by-name/be/beekeeper-studio/package.nix
@@ -160,5 +160,9 @@ stdenv.mkDerivation (finalAttrs: {
       "aarch64-darwin"
       "x86_64-darwin"
     ];
+    # https://github.com/beekeeper-studio/beekeeper-studio/blob/a19c6bc11aaad4692d44f303be150443734c7fb7/apps/studio/package.json#L200
+    knownVulnerabilities = [
+      "Electron 39 is EOL"
+    ];
   };
 })
