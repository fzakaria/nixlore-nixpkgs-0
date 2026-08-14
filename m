From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchipfs: enable strictDeps, enable structuredAttrs
Date: Fri, 14 Aug 2026 20:28:10 +0000
Message-ID: <552759.patch.b7d855262250@nixpkgs.nixlore.dev>
In-Reply-To: <552759@nixpkgs.nixlore.dev>
References: <552759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552759/commits/b7d855262250e022c125d4faa8a974aec1b1222d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchipfs/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/build-support/fetchipfs/default.nix b/pkgs/build-support/fetchipfs/default.nix
index 10da9cf0a099..c1e2908ffd17 100644
--- a/pkgs/build-support/fetchipfs/default.nix
+++ b/pkgs/build-support/fetchipfs/default.nix
@@ -28,6 +28,9 @@ lib.fetchers.withNormalizedHash
       builder = ./builder.sh;
       nativeBuildInputs = [ curl ];
 
+      strictDeps = true;
+      __structuredAttrs = true;
+
       # New-style output content requirements.
       inherit outputHash outputHashAlgo;
       outputHashMode = "recursive";
