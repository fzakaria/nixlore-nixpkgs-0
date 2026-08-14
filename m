From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] cypress: mark as insecure due to EOL vendored Electron
Date: Fri, 14 Aug 2026 19:53:49 +0000
Message-ID: <552746.patch.c184ce266fa2@nixpkgs.nixlore.dev>
In-Reply-To: <552746@nixpkgs.nixlore.dev>
References: <552746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552746/commits/c184ce266fa2f2bda7bbc5dc1176e8e63dd3ddb8
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cy/cypress/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/cy/cypress/package.nix b/pkgs/by-name/cy/cypress/package.nix
index 0bc132727e15..cfebc5d8ce5d 100644
--- a/pkgs/by-name/cy/cypress/package.nix
+++ b/pkgs/by-name/cy/cypress/package.nix
@@ -127,5 +127,9 @@ stdenv.mkDerivation rec {
       Crafter
       jonhermansen
     ];
+    # https://github.com/cypress-io/cypress/blob/3cbfbe76b02816280e1d9fa5bf1d30e0e39aaaf1/package.json#L144
+    knownVulnerabilities = [
+      "Electron 33 is EOL"
+    ];
   };
 }
