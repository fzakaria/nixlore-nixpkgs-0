From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [25.05] orogene: mark vulnerable
Date: Sat, 25 Oct 2025 02:13:44 +0000
Message-ID: <455424.patch.3f52daf3ff78@nixpkgs.nixlore.dev>
In-Reply-To: <455424@nixpkgs.nixlore.dev>
References: <455424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455424/commits/3f52daf3ff78d90fa5600292382bea1ea6f00eb1
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: Marking vulnerable a package that will be dropped on master
---
 pkgs/by-name/or/orogene/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/or/orogene/package.nix b/pkgs/by-name/or/orogene/package.nix
index 7c58ecebee2a..69a445a03275 100644
--- a/pkgs/by-name/or/orogene/package.nix
+++ b/pkgs/by-name/or/orogene/package.nix
@@ -57,5 +57,8 @@ rustPlatform.buildRustPackage rec {
     ];
     maintainers = with maintainers; [ figsoda ];
     mainProgram = "oro";
+    knownVulnerabilities = [
+      "'orogene' uses a wasm-specific fork of async-tar that is vulnerable to CVE-2025-62518, which is not supported by its upstream"
+    ];
   };
 }
