From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] buildbotPackages.buildbot-worker: don't check metadata
Date: Wed, 17 Jun 2026 20:51:51 +0000
Message-ID: <532778.patch.0fdd6cabaa1a@nixpkgs.nixlore.dev>
In-Reply-To: <532778@nixpkgs.nixlore.dev>
References: <532778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532778/commits/0fdd6cabaa1acf4af5087003c5aabab31bf9d94e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/continuous-integration/buildbot/worker.nix           | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/tools/continuous-integration/buildbot/worker.nix b/pkgs/development/tools/continuous-integration/buildbot/worker.nix
index ad464fc47ebb..b8da7fd6ba3e 100644
--- a/pkgs/development/tools/continuous-integration/buildbot/worker.nix
+++ b/pkgs/development/tools/continuous-integration/buildbot/worker.nix
@@ -48,6 +48,9 @@ buildPythonPackage {
     psutil
   ];
 
+  # the date-based version of buildbot-worker doesn't align with buildbot's version
+  dontCheckPythonMetadata = true;
+
   passthru.tests = {
     smoke-test = nixosTests.buildbot;
   };
