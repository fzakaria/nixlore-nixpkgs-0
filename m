From: "John Shaffer" <jdsha@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] babashka: Set DEPS_CLJ_TOOLS_VERSION
Date: Wed, 06 Aug 2025 03:07:17 +0000
Message-ID: <431336.patch.3556839847e5@nixpkgs.nixlore.dev>
In-Reply-To: <431336@nixpkgs.nixlore.dev>
References: <431336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431336/commits/3556839847e58fc8b16d89d11da651331a9b28c9
X-GitHub-Login: john-shaffer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #431312
---
 pkgs/development/interpreters/babashka/wrapped.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/babashka/wrapped.nix b/pkgs/development/interpreters/babashka/wrapped.nix
index cfdfc0910b6b..29a091fcf04f 100644
--- a/pkgs/development/interpreters/babashka/wrapped.nix
+++ b/pkgs/development/interpreters/babashka/wrapped.nix
@@ -42,6 +42,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       makeWrapper "${babashka-unwrapped}/bin/bb" "$out/bin/bb" \
         --inherit-argv0 \
         --set-default DEPS_CLJ_TOOLS_DIR $out/clojure_tools \
+        --set-default DEPS_CLJ_TOOLS_VERSION ${clojureToolsBabashka.version} \
         --set-default JAVA_HOME ${jdkBabashka}
 
       installShellCompletion --cmd bb --bash ${babashka-unwrapped}/share/bash-completion/completions/bb.bash
