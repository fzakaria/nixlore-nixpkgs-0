From: "Gerhard Schwanzer" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jirafeau: 4.4.0 -> 4.7.2
Date: Sun, 02 Aug 2026 17:35:42 +0000
Message-ID: <548488.patch.d6fb3e88631c@nixpkgs.nixlore.dev>
In-Reply-To: <548488@nixpkgs.nixlore.dev>
References: <548488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548488/commits/d6fb3e88631c45422b4c5627262241857906cc4a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.com/jirafeau/Jirafeau/-/blob/4.7.2/CHANGELOG.md

Update to the continued official project namespace. This release contains the fix for CVE-2026-1466; extend the NixOS test with the vulnerable preview contract.

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)
(cherry picked from commit 44bfa48ab50ed97c09e4f674dcc755075c573a3f)
---
 nixos/modules/services/web-apps/jirafeau.nix |  2 +-
 nixos/tests/jirafeau.nix                     | 15 +++++++++++++++
 pkgs/by-name/ji/jirafeau/package.nix         |  8 ++++----
 3 files changed, 20 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/web-apps/jirafeau.nix b/nixos/modules/services/web-apps/jirafeau.nix
index c1accf047c10..3ebb9beab22e 100644
--- a/nixos/modules/services/web-apps/jirafeau.nix
+++ b/nixos/modules/services/web-apps/jirafeau.nix
@@ -52,7 +52,7 @@ in
       '';
       description =
         let
-          documentationLink = "https://gitlab.com/mojo42/Jirafeau/-/blob/${cfg.package.version}/lib/config.original.php";
+          documentationLink = "https://gitlab.com/jirafeau/Jirafeau/-/blob/${cfg.package.version}/lib/config.original.php";
         in
         ''
           Jirefeau configuration. Refer to <${documentationLink}> for supported
diff --git a/nixos/tests/jirafeau.nix b/nixos/tests/jirafeau.nix
index ebbd637a13ec..b723b1652c1a 100644
--- a/nixos/tests/jirafeau.nix
+++ b/nixos/tests/jirafeau.nix
@@ -18,5 +18,20 @@
     machine.wait_for_unit("nginx.service")
     machine.wait_for_open_port(80)
     machine.succeed("curl -sSfL http://localhost/ | grep 'Jirafeau'")
+
+    machine.succeed("printf '%s' '<svg xmlns=\"http://www.w3.org/2000/svg\"><script>alert(1)</script></svg>' > /tmp/preview.svg")
+    link = machine.succeed(
+        "curl --fail --silent --show-error "
+        "-F time=month -F 'file=@/tmp/preview.svg;type=image' "
+        "http://localhost/script.php"
+    ).splitlines()[0]
+    headers = machine.succeed(
+        f"curl --fail --silent --show-error --dump-header - "
+        f"--output /tmp/preview-response 'http://localhost/f.php?h={link}&p=1'"
+    )
+    header_lines = {line.lower() for line in headers.splitlines()}
+    assert "x-content-type-options: nosniff" in header_lines
+    assert "content-type: image" in header_lines
+    machine.succeed("cmp /tmp/preview.svg /tmp/preview-response")
   '';
 }
diff --git a/pkgs/by-name/ji/jirafeau/package.nix b/pkgs/by-name/ji/jirafeau/package.nix
index d590bc92c420..52a016b95774 100644
--- a/pkgs/by-name/ji/jirafeau/package.nix
+++ b/pkgs/by-name/ji/jirafeau/package.nix
@@ -14,13 +14,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "jirafeau";
-  version = "4.4.0";
+  version = "4.7.2";
 
   src = fetchFromGitLab {
-    owner = "mojo42";
+    owner = "jirafeau";
     repo = "Jirafeau";
     rev = finalAttrs.version;
-    hash = "sha256-jJ2r8XTtAzawTVo2A2pDwy7Z6KHeyBkgXXaCPY0w/rg=";
+    hash = "sha256-zCmSdlHkYQVQXBeVk8AUPoC0UBxz3hWIdM2tGmnLTrw=";
   };
 
   installPhase = ''
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Website permitting upload of a file in a simple way and giving a unique link to it";
     license = lib.licenses.agpl3Plus;
-    homepage = "https://gitlab.com/mojo42/Jirafeau";
+    homepage = "https://gitlab.com/jirafeau/Jirafeau";
     platforms = lib.platforms.all;
     maintainers = [ ];
   };
