From: "astorhaug" <storhaug.3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix `vapoursynth` Python-based plugins on Darwin
Date: Thu, 04 Dec 2025 03:08:21 +0000
Message-ID: <467710.patch.2ceb12dc3828@nixpkgs.nixlore.dev>
In-Reply-To: <467710@nixpkgs.nixlore.dev>
References: <467710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467710/commits/2ceb12dc38289237912416571f58fd6f0c3ae482
X-GitHub-Login: andersstorhaug
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vapoursynth/plugin-interface.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/va/vapoursynth/plugin-interface.nix b/pkgs/by-name/va/vapoursynth/plugin-interface.nix
index a9abdd63abef..4a9ccec4ca51 100644
--- a/pkgs/by-name/va/vapoursynth/plugin-interface.nix
+++ b/pkgs/by-name/va/vapoursynth/plugin-interface.nix
@@ -57,6 +57,11 @@ if stdenv.hostPlatform.isDarwin then
     configureFlags = (previousAttrs.configureFlags or [ ]) ++ [
       "--with-plugindir=${pluginsEnv}/lib/vapoursynth"
     ];
+    postInstall = vapoursynth.postInstall + ''
+      for pythonPlugin in ${pythonEnvironment}/${python3.sitePackages}/*; do
+          ln -s $pythonPlugin $out/''${pythonPlugin#"${pythonEnvironment}/"}
+      done
+    '';
   })
 else
   runCommand "${vapoursynth.name}-with-plugins"
