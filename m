From: "damhiya" <damhiya@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] coqPackages.parseque: add version guard
Date: Sun, 26 Apr 2026 10:56:52 +0000
Message-ID: <513668.patch.af6e411155e6@nixpkgs.nixlore.dev>
In-Reply-To: <513668@nixpkgs.nixlore.dev>
References: <513668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513668/commits/af6e411155e6918eb90d6174809cd0db7f3d51e9
X-GitHub-Login: damhiya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/parseque/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/coq-modules/parseque/default.nix b/pkgs/development/coq-modules/parseque/default.nix
index b027d9a54a22..6c7998e30fe8 100644
--- a/pkgs/development/coq-modules/parseque/default.nix
+++ b/pkgs/development/coq-modules/parseque/default.nix
@@ -30,9 +30,11 @@ let
       license = lib.licenses.mit;
     };
   };
+  useRocqPackages =
+    if builtins.isNull version then coq.rocqPackages ? parseque else lib.versionAtLeast version "0.3.0";
 in
 # this is just a wrapper for rocqPackages.parseque for Rocq >= 9.0
-if coq.rocqPackages ? parseque then
+if useRocqPackages then
   coq.rocqPackages.parseque.override {
     inherit version;
     inherit (coq.rocqPackages) rocq-core;
