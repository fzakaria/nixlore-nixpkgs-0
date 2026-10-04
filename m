From: "Steven Merino" <115487425+yuuhikaze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] structurizr-cli: add graphviz to wrapper PATH
Date: Sun, 04 Oct 2026 20:25:15 +0000
Message-ID: <570268.patch.ea64ee70d2de@nixpkgs.nixlore.dev>
In-Reply-To: <570268@nixpkgs.nixlore.dev>
References: <570268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570268/commits/ea64ee70d2de1fae5d05bd3f05e80ba74c10d944
X-GitHub-Login: yuuhikaze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The DSL's autoLayout feature shells out to graphviz to compute element
coordinates. graphviz is not on the wrapper's PATH, so any workspace using
autoLayout fails:

  java.io.IOException: Cannot run program "dot": error=2, No such file or directory

Upstream's own packaging treats graphviz as a runtime dependency of the export
command (the AUR package lists it under optdepends for exactly this reason).

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/by-name/st/structurizr-cli/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/st/structurizr-cli/package.nix b/pkgs/by-name/st/structurizr-cli/package.nix
index 5db3e8af4252..dc1a48b6e6d2 100644
--- a/pkgs/by-name/st/structurizr-cli/package.nix
+++ b/pkgs/by-name/st/structurizr-cli/package.nix
@@ -6,6 +6,7 @@
   coreutils,
   findutils,
   gnused,
+  graphviz,
   jre,
   gradle,
   makeBinaryWrapper,
@@ -98,6 +99,7 @@ stdenv.mkDerivation (finalAttrs: {
           coreutils
           findutils
           gnused
+          graphviz
           jre
         ]
       }"
