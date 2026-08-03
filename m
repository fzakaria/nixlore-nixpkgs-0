From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustPlatform.maturinBuildHook: support custom buildPhase
Date: Mon, 03 Aug 2026 21:44:34 +0000
Message-ID: <548947.patch.f6cd5d1e0bcb@nixpkgs.nixlore.dev>
In-Reply-To: <548947@nixpkgs.nixlore.dev>
References: <548947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548947/commits/f6cd5d1e0bcbdb2dd2e3adfa1ebbe3e84a1c2e39
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume it was unconditional due to the race conflict with pypaBuildHook.
---
 pkgs/build-support/rust/hooks/maturin-build-hook.sh | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/hooks/maturin-build-hook.sh b/pkgs/build-support/rust/hooks/maturin-build-hook.sh
index 3f4625a4bc32..ca1bad958253 100644
--- a/pkgs/build-support/rust/hooks/maturin-build-hook.sh
+++ b/pkgs/build-support/rust/hooks/maturin-build-hook.sh
@@ -48,4 +48,6 @@ maturinBuildHook() {
     echo "Finished maturinBuildHook"
 }
 
-buildPhase=maturinBuildHook
+if [[ -z "${dontMaturinBuild:-}" && ( -z "${buildPhase:-}" || "$buildPhase" = pypaBuildPhase ) ]]; then
+    buildPhase=maturinBuildHook
+fi
