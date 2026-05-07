From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beets: mark as vulnerable to XSS
Date: Thu, 07 May 2026 09:49:50 +0000
Message-ID: <517614.patch.c7467d63cfd6@nixpkgs.nixlore.dev>
In-Reply-To: <517614@nixpkgs.nixlore.dev>
References: <517614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517614/commits/c7467d63cfd6974855d5730e330fcdb7874f7ac7
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #517172 for release-25.11.

Not-cherry-picked-because: `beets` has had too many breaking changes in
the releases between 2.5.1 (version on `release-25.11` branch), and
2.11.0 (latest release). Hence backporting all of these changes is not
appropriate. Also since this vulnerability is not so severe - affects
only the bundled web UI and users who wish to cling onto release-25.11 for
the rest of the month, can still install beets with this vulnerability
and live with it.
---
 pkgs/development/python-modules/beets/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/beets/default.nix b/pkgs/development/python-modules/beets/default.nix
index 250f1ea62d72..68274ac1763d 100644
--- a/pkgs/development/python-modules/beets/default.nix
+++ b/pkgs/development/python-modules/beets/default.nix
@@ -489,6 +489,9 @@ buildPythonPackage rec {
       lovesegfault
       pjones
     ];
+    knownVulnerabilities = [
+      "CVE-2026-42052: Improper Neutralization of Input During Web Page Generation ('Cross-site Scripting')"
+    ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "beet";
   };
