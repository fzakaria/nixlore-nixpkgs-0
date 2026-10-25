From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] paraview-headless: init
Date: Sun, 25 Oct 2026 16:30:53 +0000
Message-ID: <578880.patch.8fc61d288d4e@nixpkgs.nixlore.dev>
In-Reply-To: <578880@nixpkgs.nixlore.dev>
References: <578880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578880/commits/8fc61d288d4ebe823bf439118c213ee3b748e2dd
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

paraview without the Qt GUI and MPI, for offscreen (EGL) rendering with
pvpython/pvbatch/pvserver on servers and in sandboxes. It uses its own
pname so it does not collide with paraview in nix-env.

Assisted-by: Claude Code (Claude Opus 5.5)
Assisted-by: Claude Code (Claude Sonnet 5.5)
---
 pkgs/by-name/pa/paraview-headless/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)
 create mode 100644 pkgs/by-name/pa/paraview-headless/package.nix

diff --git a/pkgs/by-name/pa/paraview-headless/package.nix b/pkgs/by-name/pa/paraview-headless/package.nix
new file mode 100644
index 000000000000..dccc7830fe8e
--- /dev/null
+++ b/pkgs/by-name/pa/paraview-headless/package.nix
@@ -0,0 +1,9 @@
+{ paraview }:
+
+# Without the Qt GUI and MPI: pvpython/pvbatch/pvserver for offscreen
+# (EGL) rendering on servers and in sandboxes.
+(paraview.override {
+  withQt = false;
+  mpiSupport = false;
+}).overrideAttrs
+  { pname = "paraview-headless"; }
