From: "Jonathan Gopel" <jgopel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafana: Disable daemon left behind after build
Date: Fri, 20 Nov 2026 16:42:50 +0000
Message-ID: <590908.patch.acc450350ab4@nixpkgs.nixlore.dev>
In-Reply-To: <590908@nixpkgs.nixlore.dev>
References: <590908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590908/commits/acc450350ab4f454992aff32a54e0d8397859247
X-GitHub-Login: jgopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prior to this commit, when `grafana` build it leaves behind a daemon for
Nx (not a typo), Grafana's build system. In a build on a multi-user
`nix` install, this is not much of a problem because the daemon will
automatically kill anything left over after a build, but on a
single-user `nix` install there is no daemon to do this cleanup and so
the build fails because there are leftover processes. I originally
encountered this on a single-user `nix` installation in a CI pipeline.

This daemon's purpose is to monitor for additional file changes to
update the build graph to speed up future builds. Grafana automatically
disables Nx in Docker containers and CI environments, per
https://nx.dev/docs/reference/nx-daemon#daemon-behavior-in-containers.
Given how similar the `nix` usecase is to the use cases in which Grafana
already disables the daemon, this commit disables it during nix builds.

This issue was RCA'd by Opus 5.5. I developed the fix, researched the
details of Nx, and wrote the commit note by hand. Opus 5.5 then assisted
in ensuring this worked as-expected across Darwin and Linux.
---
 pkgs/by-name/gr/grafana/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/gr/grafana/package.nix b/pkgs/by-name/gr/grafana/package.nix
index 3f90865da009..c4768c2935bf 100644
--- a/pkgs/by-name/gr/grafana/package.nix
+++ b/pkgs/by-name/gr/grafana/package.nix
@@ -46,6 +46,10 @@ buildGo127Module (finalAttrs: {
     CYPRESS_INSTALL_BINARY = 0;
     PUPPETEER_SKIP_DOWNLOAD = 1;
 
+    # If this isn't turned off, a grafana build leaves behind a daemon
+    # monitoring for additional file changes.
+    NX_DAEMON = "false";
+
     # The build OOMs on memory constrained aarch64 without this
     NODE_OPTIONS = "--max_old_space_size=4096";
   };
