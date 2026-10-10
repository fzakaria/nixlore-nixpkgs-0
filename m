From: "Flaviu Tamas" <me@flaviutamas.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] orc: fix cross compilation
Date: Sat, 10 Oct 2026 22:00:48 +0000
Message-ID: <572615.patch.167d1aa06d26@nixpkgs.nixlore.dev>
In-Reply-To: <572615@nixpkgs.nixlore.dev>
References: <572615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572615/commits/167d1aa06d265e702e64b42355b400b5966296ed
X-GitHub-Login: flaviut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Documentation generation executes tools built for the host platform. Default developer documentation to disabled when the build platform cannot execute those tools, preserving documentation for native builds.

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/or/orc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/or/orc/package.nix b/pkgs/by-name/or/orc/package.nix
index 65ce5974e3c4..dddd1c91a344 100644
--- a/pkgs/by-name/or/orc/package.nix
+++ b/pkgs/by-name/or/orc/package.nix
@@ -7,7 +7,7 @@
   meson,
   ninja,
   hotdoc,
-  buildDevDoc ? true,
+  buildDevDoc ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
 
   # for passthru.tests
   gnuradio,
