From: "nuclearcanopy" <git_l7a153rj3z@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker: 29.9.1 -> 29.9.2
Date: Mon, 26 Oct 2026 22:26:44 +0000
Message-ID: <579417.patch.63942cdcca17@nixpkgs.nixlore.dev>
In-Reply-To: <579417@nixpkgs.nixlore.dev>
References: <579417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579417/commits/63942cdcca1712503c017b0c63e8c01392074ed0
X-GitHub-Login: nuclearcanopy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Security patch release, removes trust for certs issued by the
compromised eMudhra CA. runc/containerd pins unchanged. Hashes via the
package's own update.sh, built and ran docker --version successfully.

Assisted-by: Claude Code, claude-sonnet-5
---
 pkgs/applications/virtualization/docker/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
index 7c7d22d6c579..c4afed154a64 100644
--- a/pkgs/applications/virtualization/docker/default.nix
+++ b/pkgs/applications/virtualization/docker/default.nix
@@ -426,14 +426,14 @@ in
 
   docker_29 =
     let
-      version = "29.9.1";
+      version = "29.9.2";
     in
     callPackage dockerGen {
       inherit version;
       cliRev = "v${version}";
-      cliHash = "sha256-VPFDP86mR2hvGVyVN2jfcG1yQK1B9Rzagjbjp/eSZn8=";
+      cliHash = "sha256-4zkbutgBREYn90r5cxc/dH7VAKCway3VLtENXbRjvCw=";
       mobyRev = "docker-v${version}";
-      mobyHash = "sha256-HG4lS0ltOLQJJGbei2soA08sj+fG0zgZI8YBVocMb5s=";
+      mobyHash = "sha256-GZClQfJCONvkUUjX0rrTNWeSPgA8cmpDlAj5vDUtzL0=";
       runcRev = "v1.5.2";
       runcHash = "sha256-DOEnEK/1KlMCzJHW5bWCVChfBUzWOgbgPJn7GMatwAc=";
       containerdRev = "v2.4.2";
