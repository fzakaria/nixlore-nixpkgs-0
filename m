From: "Popax21" <popax@popax21.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildFHSEnv: bind /etc/egl for nvidia-x11 drivers
Date: Fri, 23 Oct 2026 20:41:14 +0000
Message-ID: <578041.patch.137f4550ad08@nixpkgs.nixlore.dev>
In-Reply-To: <578041@nixpkgs.nixlore.dev>
References: <578041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578041/commits/137f4550ad08c546b1bcfa0606f6a846662888cf
X-GitHub-Login: Popax21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bind `/etc/egl` into FHS enviroments as a generic fix for #372135.\
This is required for EGL / OpenGL-on-Wayland to work properly in such environments on NVIDIA systems, where the drivers hardcode `/etc/egl/egl_external_platform.d:/usr/share/egl/egl_external_platform.d` as the default search path.
---
 pkgs/build-support/build-fhsenv-bubblewrap/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
index efa20e5343ad..f730e517d5fd 100644
--- a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
+++ b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
@@ -129,6 +129,8 @@ lib.makeOverridable (
               "pki"
               # Custom dconf profiles
               "dconf"
+              # EGL platform definitions (required by nvidia-x11)
+              "egl"
             ];
           in
           map (path: "/etc/${path}") files;
