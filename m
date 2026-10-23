From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.polygon3: disable auto updates
Date: Fri, 23 Oct 2026 14:57:34 +0000
Message-ID: <577909.patch.b6c3f283fe6e@nixpkgs.nixlore.dev>
In-Reply-To: <577909@nixpkgs.nixlore.dev>
References: <577909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577909/commits/b6c3f283fe6e2bf4b442f01b40958d569f6aa62a
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Letting automatic updates run on this package produces counterproductive
PRs.  Add the magic string per the [nixpkgs-update FAQ][0] to prevent
new PRs being created.

[0]: https://nixos.github.io/nixpkgs-update/nixpkgs-maintainer-faq/
---
 pkgs/development/python-modules/polygon3/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/polygon3/default.nix b/pkgs/development/python-modules/polygon3/default.nix
index dc697780a787..0fdc3f35afa5 100644
--- a/pkgs/development/python-modules/polygon3/default.nix
+++ b/pkgs/development/python-modules/polygon3/default.nix
@@ -6,7 +6,18 @@
 
 buildPythonPackage {
   pname = "polygon3";
+
+  # The upstream project hasn't had an update since March 2021.  The tip of the
+  # master branch is a commit marked "release 3.0.9", but the most recent tag
+  # is "3.0.8".  This means (a) there doesn't seem to be much point in
+  # regularly checking for updates, and (b) letting buildPythonPackage follow
+  # its default behaviour of setting passthru.updateScript to point to
+  # nix-update results in it opening a useless pull request like
+  # https://github.com/NixOS/nixpkgs/pull/436890
+  #
+  # nixpkgs-update: no auto update
   version = "3.0.9";
+
   format = "setuptools";
 
   src = fetchFromGitHub {
