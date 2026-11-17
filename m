From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] reindeer: skip rlimit test on darwin
Date: Tue, 17 Nov 2026 12:52:08 +0000
Message-ID: <589502.patch.759fe82aef1c@nixpkgs.nixlore.dev>
In-Reply-To: <589502@nixpkgs.nixlore.dev>
References: <589502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589502/commits/759fe82aef1ce4733d46e55b9d1e28d7aaf0c102
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/re/reindeer/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/re/reindeer/package.nix b/pkgs/by-name/re/reindeer/package.nix
index 233559f00691..70f3432f63ff 100644
--- a/pkgs/by-name/re/reindeer/package.nix
+++ b/pkgs/by-name/re/reindeer/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   rustPlatform,
   fetchFromGitHub,
   libgit2,
@@ -32,6 +33,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     sqlite
   ];
 
+  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    # The sandbox's open-file soft limit is above kern.maxfilesperproc, so
+    # "raising" it to the capped maximum lowers it
+    "--skip=rlimit::tests::raise_does_not_lower_limit"
+  ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
