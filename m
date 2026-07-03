From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ibus: disable Python 2 bindings
Date: Fri, 03 Jul 2026 18:21:18 +0000
Message-ID: <538185.patch.3e396ea4a048@nixpkgs.nixlore.dev>
In-Reply-To: <538185@nixpkgs.nixlore.dev>
References: <538185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538185/commits/3e396ea4a048624217ab7431205407d43be4913f
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IBus defaults Python 2 support on and falls back to PYTHON2= when python2 is not found. In nixpkgs, that makes the Python 2 and Python 3 pygobject override installs target the same Python 3 output path, racing over gi/overrides/IBus.py during parallel install.

Disable Python 2 support explicitly; nixpkgs builds the Python 3 bindings here.

Assisted-by: OpenAI Codex (GPT-5)
---
 pkgs/by-name/ib/ibus/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ib/ibus/package.nix b/pkgs/by-name/ib/ibus/package.nix
index 8e8502ff557a..a41693ef20f0 100644
--- a/pkgs/by-name/ib/ibus/package.nix
+++ b/pkgs/by-name/ib/ibus/package.nix
@@ -128,6 +128,7 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-python=${python3BuildEnv.interpreter}"
     (lib.enableFeature (!libOnly && dconf != null) "dconf")
     (lib.enableFeature (!libOnly && libnotify != null) "libnotify")
+    "--disable-python2"
     (lib.enableFeature withWayland "wayland")
     (lib.enableFeature enableUI "ui")
     (lib.enableFeature (!libOnly) "gtk3")
