From: "pg" <pipegalera@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] github-desktop: fix OAuth sign-in on Linux
Date: Sun, 18 Oct 2026 14:21:38 +0000
Message-ID: <575624.patch.f105c47a6d0b@nixpkgs.nixlore.dev>
In-Reply-To: <575624@nixpkgs.nixlore.dev>
References: <575624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575624/commits/f105c47a6d0baae6efd0f156531e43c4488fb5f5
X-GitHub-Login: pipegalera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signing in hangs after authorizing in the browser. xdg-open launches
`github-desktop x-github-desktop-dev-auth://oauth?...`, which forwards
its argv to the running instance via Electron's second-instance event.
Upstream only looks for a protocol URL there on Windows (behind
--protocol-launcher); macOS receives it via open-url, which never fires
on Linux. The callback is therefore dropped.

Take the same argv-scanning path on Linux when an argument starts with
one of the registered protocols.

Fixes #344911

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/gi/github-desktop/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/gi/github-desktop/package.nix b/pkgs/by-name/gi/github-desktop/package.nix
index 2775505dee68..9044d5e2091d 100644
--- a/pkgs/by-name/gi/github-desktop/package.nix
+++ b/pkgs/by-name/gi/github-desktop/package.nix
@@ -46,6 +46,18 @@ stdenv.mkDerivation (finalAttrs: {
     postCheckout = "git -C $out rev-parse HEAD > $out/.gitrev";
   };
 
+  # The OAuth callback (x-github-desktop-dev-auth://...) is forwarded to the
+  # running instance as second-instance argv, but upstream only looks for
+  # protocol URLs there on Windows (macOS uses `open-url`, which never fires
+  # on Linux), so sign-in hangs. Take the same path on Linux.
+  # https://github.com/NixOS/nixpkgs/issues/344911
+  postPatch = ''
+    substituteInPlace app/src/main-process/main.ts \
+      --replace-fail \
+        "if (__WIN32__ && args['protocol-launcher'] === true) {" \
+        "if ((__WIN32__ && args['protocol-launcher'] === true) || (__LINUX__ && argv.some(arg => Array.from(possibleProtocols).some(p => arg.startsWith(\`\''${p}://\`))))) {"
+  '';
+
   yarnBuildScript = "build:prod";
 
   buildInputs = [
