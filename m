From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] versionCheckHook: emit warning when falling back to pname
Date: Tue, 21 Oct 2025 15:00:15 +0000
Message-ID: <454228.patch.cf3fc8e36e19@nixpkgs.nixlore.dev>
In-Reply-To: <454228@nixpkgs.nixlore.dev>
References: <454228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454228/commits/cf3fc8e36e19cec1cf200cff66af1a0515e9043b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 32a6fb65a103f1021cb6c1d361273367034e4e37)
---
 pkgs/by-name/ve/versionCheckHook/hook.sh | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ve/versionCheckHook/hook.sh b/pkgs/by-name/ve/versionCheckHook/hook.sh
index 4347bc56ab5b..d0db5953b891 100644
--- a/pkgs/by-name/ve/versionCheckHook/hook.sh
+++ b/pkgs/by-name/ve/versionCheckHook/hook.sh
@@ -30,6 +30,11 @@ versionCheckHook(){
     elif [[ ! -z "${NIX_MAIN_PROGRAM-}" ]]; then
         cmdProgram="${!outputBin}/bin/${NIX_MAIN_PROGRAM}"
     elif [[ ! -z "${pname-}" ]]; then
+        echo "versionCheckHook: Package \`${pname}\` does not have the \`meta.mainProgram\` attribute." \
+            "We'll assume that the main program has the same name for now, but this behavior is deprecated," \
+            "because it leads to surprising errors when the assumption does not hold." \
+            "If the package has a main program, please set \`meta.mainProgram\` in its definition to make this warning go away." \
+            "Should the binary that outputs the intended version differ from \`meta.mainProgram\`, consider setting \`versionCheckProgram\` instead." >&2
         cmdProgram="${!outputBin}/bin/${pname}"
     else
         echo "versionCheckHook: \$NIX_MAIN_PROGRAM, \$versionCheckProgram and \$pname are all empty, so" \
