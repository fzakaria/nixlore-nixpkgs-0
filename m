From: "William Brockhus" <pickeringw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] octoprint.plugins.printtimegenius: fix missing pkg_resources dependency
Date: Tue, 15 Sep 2026 04:05:41 +0000
Message-ID: <563428.patch.e648370fca84@nixpkgs.nixlore.dev>
In-Reply-To: <563428@nixpkgs.nixlore.dev>
References: <563428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563428/commits/e648370fca846bdec4ed280cc4fb829fd65bd246
X-GitHub-Login: YodaDaCoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The plugin imports pkg_resources at module load time but only declares
psutil and sarge as propagated dependencies, so it fails to load under
OctoPrint:

  ModuleNotFoundError: No module named 'pkg_resources'

setuptools no longer ships pkg_resources as of 83.0.0, so add
pkg-resources-backport, nixpkgs' compat shim for this already used by
several other packages (e.g. slack-bolt, liccheck, webargs).

Assisted-by: Claude Code (claude-sonnet-5)
---
 pkgs/by-name/oc/octoprint/plugins.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/oc/octoprint/plugins.nix b/pkgs/by-name/oc/octoprint/plugins.nix
index e7fef2ce11c7..ff4936be5675 100644
--- a/pkgs/by-name/oc/octoprint/plugins.nix
+++ b/pkgs/by-name/oc/octoprint/plugins.nix
@@ -406,6 +406,7 @@ in
     propagatedBuildInputs = with super; [
       psutil
       sarge
+      pkg-resources-backport
     ];
 
     preConfigure = ''
