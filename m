From: "rszyma" <rszyma.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osu-lazer-bin: fix opengl renderer on nvidia + wayland
Date: Sat, 15 Nov 2025 21:58:53 +0000
Message-ID: <462052.patch.4fcc7391dddc@nixpkgs.nixlore.dev>
In-Reply-To: <462052@nixpkgs.nixlore.dev>
References: <462052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462052/commits/4fcc7391dddc38233b01b1f0405fe72bcf75b44e
X-GitHub-Login: rszyma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osu-lazer-bin/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/os/osu-lazer-bin/package.nix b/pkgs/by-name/os/osu-lazer-bin/package.nix
index 0f697eaf9f97..5ce5be4cd8f4 100644
--- a/pkgs/by-name/os/osu-lazer-bin/package.nix
+++ b/pkgs/by-name/os/osu-lazer-bin/package.nix
@@ -90,6 +90,11 @@ else
 
     extraPkgs = pkgs: with pkgs; [ icu ];
 
+    # fix OpenGL renderer on nvidia + wayland
+    extraBwrapArgs = [
+      "--ro-bind-try /etc/egl/egl_external_platform.d /etc/egl/egl_external_platform.d"
+    ];
+
     extraInstallCommands =
       let
         contents = appimageTools.extract { inherit pname version src; };
