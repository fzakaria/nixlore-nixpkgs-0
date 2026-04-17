From: "Oskar" <115482671+oskarwires@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claude-code: fix permissions on seccomp helper
Date: Fri, 17 Apr 2026 15:50:15 +0000
Message-ID: <510952.patch.032591273d30@nixpkgs.nixlore.dev>
In-Reply-To: <510952@nixpkgs.nixlore.dev>
References: <510952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510952/commits/032591273d30e8e2864e598447c63783ac2812cd
X-GitHub-Login: oskarwires
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The binary was introduced in 2.1.96 and has shipped with incorrect permissions in every version since. This is a known upstream bug (anthropics/claude-code#43367) but no upstream fix yet. Set the exec bit in postPatch as a workaround!

Fixes #510938
---
 pkgs/by-name/cl/claude-code/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
index 89dc381fe00f..51841edf3b9f 100644
--- a/pkgs/by-name/cl/claude-code/package.nix
+++ b/pkgs/by-name/cl/claude-code/package.nix
@@ -32,6 +32,11 @@ buildNpmPackage (finalAttrs: {
     # https://github.com/anthropics/claude-code/issues/15195
     substituteInPlace cli.js \
           --replace-fail '#!/bin/sh' '#!/usr/bin/env sh'
+
+    # The npm tarball ships apply-seccomp as mode 0644, causing
+    # sandbox failures when bash tries to exec it
+    # https://github.com/anthropics/claude-code/issues/43367
+    chmod +x vendor/seccomp/*/apply-seccomp
   '';
 
   dontNpmBuild = true;
