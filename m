From: "Oliver Schmidt" <os@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vinyl-cache: 9.0.1 -> 9.0.2
Date: Thu, 05 Nov 2026 13:08:26 +0000
Message-ID: <583609.patch.fd30c1c75685@nixpkgs.nixlore.dev>
In-Reply-To: <583609@nixpkgs.nixlore.dev>
References: <583609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583609/commits/fd30c1c7568593cadee5f63f4fbfb0c1fb407627
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

release notes: https://vinyl-cache.org/releases/rel9.0.2.html#rel9-0-2

Security release that fixes VSV00020.

(cherry picked from commit f57ded7c85d527374af1fced9d3b9af5879d45d6)
---
 .../0001-Makefile-do-not-create-VINYL_STATE_DIR.patch        | 2 +-
 pkgs/servers/vinyl-cache/default.nix                         | 5 +++--
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/vinyl-cache/0001-Makefile-do-not-create-VINYL_STATE_DIR.patch b/pkgs/servers/vinyl-cache/0001-Makefile-do-not-create-VINYL_STATE_DIR.patch
index 60e2ce2de754..2645f552a072 100644
--- a/pkgs/servers/vinyl-cache/0001-Makefile-do-not-create-VINYL_STATE_DIR.patch
+++ b/pkgs/servers/vinyl-cache/0001-Makefile-do-not-create-VINYL_STATE_DIR.patch
@@ -17,7 +17,7 @@ diff --git a/Makefile.in b/Makefile.in
  endif
  
  install-data-local:
--	$(install_sh) -d -m 0755 "${VINYL_STATE_DIR}"
+-	$(install_sh) -d -m 0755 "$(DESTDIR)/${VINYL_STATE_DIR}"
  
  distclean-local:
  	-find . '(' -name '*.gcda' -o -name '*.gcda' ')' -exec rm '{}' ';'
diff --git a/pkgs/servers/vinyl-cache/default.nix b/pkgs/servers/vinyl-cache/default.nix
index 32e2099aa3c3..18f277bfef0c 100644
--- a/pkgs/servers/vinyl-cache/default.nix
+++ b/pkgs/servers/vinyl-cache/default.nix
@@ -24,6 +24,7 @@ let
   # a) do not want a configurable option here, as most of the handling depends
   # on the version and the compile time options.
   # b) Vinyl Cache prefers RAM backed stateDirs due to shared memory usage.
+  # https://vinyl-cache.org/docs/trunk/installation/platformnotes.html#on-linux-use-tmpfs-for-the-workdir
   # /var/run (RAM backed) is a very good fit as long as it is *not* mounted as
   # `noexec`, which is currently not the case in NixOS but in other distros.
   # https://code.vinyl-cache.org/vinyl-cache/vinyl-cache/issues/4477
@@ -146,7 +147,7 @@ in
 {
   # EOL 2027-03-16
   vinyl-cache_9 = generic {
-    version = "9.0.1";
-    hash = "sha256-Lo7GfNIT6mhkx2OTnWSRICVVc0L60qX/2mx8W1m96xc=";
+    version = "9.0.2";
+    hash = "sha256-fkgwYphcZ6nykB+iD3Ewl8cAHWl1SfRGfL+BI+tsacc=";
   };
 }
