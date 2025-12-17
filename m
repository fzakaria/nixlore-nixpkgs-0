From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] build-support/setup-hooks/multiple-outputs.sh: export varNames
Date: Wed, 17 Dec 2025 10:50:26 +0000
Message-ID: <471627.patch.53e566dde0aa@nixpkgs.nixlore.dev>
In-Reply-To: <471627@nixpkgs.nixlore.dev>
References: <471627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471627/commits/53e566dde0aa945e0ce7dc362eda9bc5f0dc4ba5
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least one package (libxmlb) relies on $outputLib being available to
a subprocess (gobject-introspection), but it is not when
__structuredAttrs is set.

This can be fixed locally by exporting outputLib, but I suspect a more general solution is needed
to avoid whack-a-mole.
---
 pkgs/build-support/setup-hooks/multiple-outputs.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/setup-hooks/multiple-outputs.sh b/pkgs/build-support/setup-hooks/multiple-outputs.sh
index cc3ab4816fa2..75a8542eb649 100644
--- a/pkgs/build-support/setup-hooks/multiple-outputs.sh
+++ b/pkgs/build-support/setup-hooks/multiple-outputs.sh
@@ -17,7 +17,7 @@ _assignFirst() {
     local REMOVE=REMOVE # slightly hacky - we allow REMOVE (i.e. not a variable name)
     shift
     for _var in "$@"; do
-        if [ -n "${!_var-}" ]; then eval "${varName}"="${_var}"; return; fi
+        if [ -n "${!_var-}" ]; then eval "export ${varName}"="${_var}"; return; fi
     done
     echo
     echo "error: _assignFirst: could not find a non-empty variable whose name to assign to ${varName}."
