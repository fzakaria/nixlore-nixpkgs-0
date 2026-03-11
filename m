From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] makeScriptWriter: enable strictDeps
Date: Wed, 11 Mar 2026 16:20:40 +0000
Message-ID: <498938.patch.574144cb7375@nixpkgs.nixlore.dev>
In-Reply-To: <498938@nixpkgs.nixlore.dev>
References: <498938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498938/commits/574144cb7375d6b8fb2601cca20230bcd602c7ef
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/writers/scripts.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
index 1e7121e022c5..9b75ff275f29 100644
--- a/pkgs/build-support/writers/scripts.nix
+++ b/pkgs/build-support/writers/scripts.nix
@@ -113,6 +113,7 @@ rec {
           {
             inherit makeWrapperArgs content interpreter;
             nativeBuildInputs = [ makeBinaryWrapper ];
+            strictDeps = true;
             __structuredAttrs = true;
             meta.mainProgram = name;
           }
