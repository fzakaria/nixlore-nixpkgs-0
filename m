From: "Tony Wasserka" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gradle: Check that mitmCache.updateScript is run from a valid location
Date: Mon, 02 Feb 2026 20:24:36 +0000
Message-ID: <486373.patch.2b5643491d0d@nixpkgs.nixlore.dev>
In-Reply-To: <486373@nixpkgs.nixlore.dev>
References: <486373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486373/commits/2b5643491d0da430c7f8c1cdfa4020cf77476749
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/tools/build-managers/gradle/update-deps.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/tools/build-managers/gradle/update-deps.nix b/pkgs/development/tools/build-managers/gradle/update-deps.nix
index 10db28f0fdcb..fdce0cfeec40 100644
--- a/pkgs/development/tools/build-managers/gradle/update-deps.nix
+++ b/pkgs/development/tools/build-managers/gradle/update-deps.nix
@@ -101,6 +101,12 @@ lib.makeOverridable (
           "${dirOf pkg.meta.position}/${data}"
       }"
 
+      # Check that the parent directory exists before running more costly tasks
+      if [ ! -d $(dirname "$outPath") ]; then
+        echo "Directory \"$(dirname "$outPath")\" does not exist, aborting as the next steps would fail anyway"
+        exit 1
+      fi
+
       pushd "$(mktemp -d)" >/dev/null
       MITM_CACHE_DIR="$PWD"
       trap "rm -rf '$MITM_CACHE_DIR'" SIGINT SIGTERM ERR EXIT
