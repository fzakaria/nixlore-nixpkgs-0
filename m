From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocqPackages.metarocq: fix withPackages
Date: Sun, 04 Oct 2026 04:37:33 +0000
Message-ID: <570057.patch.3db2193ed026@nixpkgs.nixlore.dev>
In-Reply-To: <570057@nixpkgs.nixlore.dev>
References: <570057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570057/commits/3db2193ed026256d0039b83ce01151b79cbadd71
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocq-modules/metarocq/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/rocq-modules/metarocq/default.nix b/pkgs/development/rocq-modules/metarocq/default.nix
index 41fa889901e8..a73f3d392f97 100644
--- a/pkgs/development/rocq-modules/metarocq/default.nix
+++ b/pkgs/development/rocq-modules/metarocq/default.nix
@@ -99,6 +99,7 @@ let
             coq.ocamlPackages.zarith
             coq.ocamlPackages.stdlib-shims
           ]
+          ++ lib.optional (package == "template-rocq") coq
           ++ metarocq-deps;
 
           patchPhase = ''
