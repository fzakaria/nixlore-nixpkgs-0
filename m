From: "Ch4s3r" <patrick.lampe.dittmer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] headroom-ai: patch wrap.py to use headroom wrapper for proxy subprocess
Date: Tue, 09 Jun 2026 14:27:16 +0000
Message-ID: <529964.patch.f5ff8ee6d3b9@nixpkgs.nixlore.dev>
In-Reply-To: <529964@nixpkgs.nixlore.dev>
References: <529964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529964/commits/f5ff8ee6d3b993c9749e50723bc325ab29a9b30a
X-GitHub-Login: Ch4s3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sys.executable in nix is the bare Python interpreter without site-packages,
causing ModuleNotFoundError when spawning the proxy subprocess via
`python3 -m headroom.cli proxy`. Call the wrapper script directly instead.

Co-Authored-By: Claude Sonnet 4.6 <noreply@anthropic.com>
---
 pkgs/development/python-modules/headroom/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/headroom/default.nix b/pkgs/development/python-modules/headroom/default.nix
index 339d036c9e2c..f15354ef8d50 100644
--- a/pkgs/development/python-modules/headroom/default.nix
+++ b/pkgs/development/python-modules/headroom/default.nix
@@ -46,6 +46,10 @@ buildPythonPackage (finalAttrs: {
   postPatch = ''
     substituteInPlace crates/headroom-core/Cargo.toml \
       --replace-fail '"ort-download-binaries-rustls-tls"' '"ort-load-dynamic"'
+    substituteInPlace headroom/cli/wrap.py \
+      --replace-fail \
+        '[sys.executable, "-m", "headroom.cli", "proxy",' \
+        '["headroom", "proxy",'
   '';
 
   nativeBuildInputs = [
