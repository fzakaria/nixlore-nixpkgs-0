From: "typeSet" <155569880+RungChungo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bolt-launcher: Added passthrough.originalSrc to toplevel package to allow nixpkgs-update to read the wrapped bolt-launcher's source
Date: Wed, 19 Aug 2026 23:59:55 +0000
Message-ID: <554527.patch.99d5bd57ab5f@nixpkgs.nixlore.dev>
In-Reply-To: <554527@nixpkgs.nixlore.dev>
References: <554527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554527/commits/99d5bd57ab5f28386c1b000e6a5aac331978031e
X-GitHub-Login: RungChungo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bolt-launcher/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/bo/bolt-launcher/package.nix b/pkgs/by-name/bo/bolt-launcher/package.nix
index 97525b2def80..a68b71daeb34 100644
--- a/pkgs/by-name/bo/bolt-launcher/package.nix
+++ b/pkgs/by-name/bo/bolt-launcher/package.nix
@@ -111,6 +111,8 @@ in
 buildFHSEnv {
   inherit (bolt) pname version;
 
+  passthru.originalSrc = bolt.src;
+
   targetPkgs =
     pkgs:
     [ bolt ]
