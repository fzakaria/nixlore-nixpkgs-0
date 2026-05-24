From: "Admin" <admin@plan.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 59/85] unsloth: make studio runnable without install.sh
Date: Sun, 24 May 2026 16:41:18 +0000
Message-ID: <523674.patch.e2549fa43921@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/e2549fa43921e47d1dac772518e1c4c75c6881f1
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bypasses the studio venv re-exec in `unsloth studio` and `unsloth studio
run` since the by-name install puts studio.backend.* on the same
sys.path as the CLI, so the upstream "Studio not set up. Run install.sh
first." path is unreachable. Also adds python-multipart, which fastapi
needs for studio's form upload routes.

Co-Authored-By: Claude Opus 4.7 (1M context) <noreply@anthropic.com>
---
 pkgs/by-name/un/unsloth/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/un/unsloth/package.nix b/pkgs/by-name/un/unsloth/package.nix
index a71112bb1aca..d905b520cefa 100644
--- a/pkgs/by-name/un/unsloth/package.nix
+++ b/pkgs/by-name/un/unsloth/package.nix
@@ -70,6 +70,14 @@ python3.pkgs.buildPythonApplication {
     # so `unsloth studio` can serve it as static assets.
     mkdir -p studio/frontend/dist
     cp -r ${studio-frontend}/. studio/frontend/dist/
+
+    # Skip the install.sh venv re-exec dance in `unsloth studio` and
+    # `unsloth studio run`. Nix installs studio.backend.* into the same
+    # site-packages as the CLI, so we can import directly. Both functions
+    # share the exact same probe line; force it to True everywhere.
+    sed -i \
+      's|in_studio_venv = sys.prefix.startswith(str(studio_venv_dir))|in_studio_venv = True  # Nix install: studio.backend is already importable|g' \
+      unsloth_cli/commands/studio.py
   '';
 
   build-system = with python3.pkgs; [
@@ -111,6 +119,7 @@ python3.pkgs.buildPythonApplication {
     fastapi
     uvicorn
     starlette
+    python-multipart
     structlog
     pyjwt
     httpx
