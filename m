From: "memk your faithful helper" <9958703+memk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beads: 1.0.3 -> 1.2.2
Date: Wed, 26 Aug 2026 06:21:46 +0000
Message-ID: <556633.patch.4b1dd9e69b4f@nixpkgs.nixlore.dev>
In-Reply-To: <556633@nixpkgs.nixlore.dev>
References: <556633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556633/commits/4b1dd9e69b4f4c8b08308514152d6fcd2013992d
X-GitHub-Login: memk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

v1.2.0 and v1.2.1 were accidentally published without release testing;
v1.2.2 is a recovery release that supersedes them by re-releasing the
tested v1.1.2 code under a higher version number. The 1.2.x-only
features (work leases, events journal, sync federation, HTTP API
server, provenance events) are not included and are expected in a
future release.

Also skips TestInstallHooksBeads_WorktreeAccess, a new test added
since 1.0.3: it installs a hook with a `#!/usr/bin/env sh` shebang and
then execs it via `git worktree add`, which fails in the Nix build
sandbox because /usr/bin/env doesn't exist there.

Assisted-by: Claude Code (Sonnet 5, claude-sonnet-5)
---
 pkgs/by-name/be/beads/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/be/beads/package.nix b/pkgs/by-name/be/beads/package.nix
index 89e8f2686234..539140303b58 100644
--- a/pkgs/by-name/be/beads/package.nix
+++ b/pkgs/by-name/be/beads/package.nix
@@ -15,16 +15,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "beads";
-  version = "1.0.3";
+  version = "1.2.2";
 
   src = fetchFromGitHub {
     owner = "gastownhall";
     repo = "beads";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-K3X67XgUl55mZS4r4V/KTbXPNqCV7fPHi8HnrDime+E=";
+    hash = "sha256-HSZ1z4WaHQDPomW6nNs8iUnld36BuHnOVaODD5mxY00=";
   };
 
-  vendorHash = "sha256-Rn1MnasYUOBbIgjFx0E6R2Zak6la1VajDkHqoiFpHtw=";
+  vendorHash = "sha256-WWEwGpCwMPD7jaz02zN745RQQqYTQttehbcT3J9hayM=";
 
   subPackages = [ "cmd/bd" ];
 
@@ -56,6 +56,9 @@ buildGoModule (finalAttrs: {
       skippedTests = [
         # Upstream test bug: version gap 0.55.0->1.0.0 triggers "very old" warning instead of expected "ok"
         "TestCheckMetadataVersionTracking"
+        # Installs a hook with a `#!/usr/bin/env sh` shebang, then exercises it via
+        # `git worktree add`; /usr/bin/env doesn't exist in the Nix build sandbox
+        "TestInstallHooksBeads_WorktreeAccess"
       ]
       ++ lib.optionals stdenv.hostPlatform.isDarwin [
         # Checks for /etc/passwd which isn't available in sandbox
