From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kdePackages.marble: unsplit outputs
Date: Tue, 09 Sep 2025 10:42:57 +0000
Message-ID: <441425.patch.483208ee9c45@nixpkgs.nixlore.dev>
In-Reply-To: <441425@nixpkgs.nixlore.dev>
References: <441425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441425/commits/483208ee9c4584b0fdc2a53f7c39b1601e36cd7e
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is kind of a hack but OK for now.
---
 pkgs/kde/gear/marble/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/kde/gear/marble/default.nix b/pkgs/kde/gear/marble/default.nix
index 9c3723815d51..797868c5fc26 100644
--- a/pkgs/kde/gear/marble/default.nix
+++ b/pkgs/kde/gear/marble/default.nix
@@ -21,6 +21,10 @@
 mkKdeDerivation {
   pname = "marble";
 
+  # breaks with split outputs
+  # FIXME: track this down
+  outputs = [ "out" ];
+
   extraNativeBuildInputs = [
     perl
     pkg-config
