From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] whisparr_3: 3.6.2-release.1727 -> 3.6.4-release.1865
Date: Mon, 12 Oct 2026 01:21:04 +0000
Message-ID: <573041.patch.8dac2fdaffba@nixpkgs.nixlore.dev>
In-Reply-To: <573041@nixpkgs.nixlore.dev>
References: <573041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573041/commits/8dac2fdaffba7c204ccdd3c3a2c752b9f14ccfdd
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whisparr_3/deps.json          |  4 +-
 .../fix-media-cover-shutdown-test-race.patch  | 42 -------------------
 pkgs/by-name/wh/whisparr_3/package.nix        | 13 ++----
 3 files changed, 5 insertions(+), 54 deletions(-)
 delete mode 100644 pkgs/by-name/wh/whisparr_3/fix-media-cover-shutdown-test-race.patch

diff --git a/pkgs/by-name/wh/whisparr_3/deps.json b/pkgs/by-name/wh/whisparr_3/deps.json
index d0322238498e..2a2697534bd7 100644
--- a/pkgs/by-name/wh/whisparr_3/deps.json
+++ b/pkgs/by-name/wh/whisparr_3/deps.json
@@ -106,8 +106,8 @@
   },
   {
     "pname": "ImpromptuInterface",
-    "version": "8.0.6",
-    "hash": "sha256-u0J8n7ShZX+lk5aX9copjwgym5TtglRGT7QtPdZeHeA="
+    "version": "8.1.0",
+    "hash": "sha256-nvHv3EsNLSBv4555WMUm4GPWHT5XECNvI6GLd+bPT40="
   },
   {
     "pname": "Instances",
diff --git a/pkgs/by-name/wh/whisparr_3/fix-media-cover-shutdown-test-race.patch b/pkgs/by-name/wh/whisparr_3/fix-media-cover-shutdown-test-race.patch
deleted file mode 100644
index ab3a81488fee..000000000000
--- a/pkgs/by-name/wh/whisparr_3/fix-media-cover-shutdown-test-race.patch
+++ /dev/null
@@ -1,42 +0,0 @@
-From a298c877ab8ff04e4d735b63108cc0bdce5bbd7b Mon Sep 17 00:00:00 2001
-From: Connor Grady <50903811+connor-grady@users.noreply.github.com>
-Date: Tue, 6 Oct 2026 06:53:48 +0000
-Subject: [PATCH] Fix: Race in
- should_release_all_blocked_overflow_producers_when_shutdown_starts
-
----
- .../MediaCoverTests/MediaCoverServiceFixture.cs   | 15 ++++++++-------
- 1 file changed, 8 insertions(+), 7 deletions(-)
-
-diff --git a/src/NzbDrone.Core.Test/MediaCoverTests/MediaCoverServiceFixture.cs b/src/NzbDrone.Core.Test/MediaCoverTests/MediaCoverServiceFixture.cs
-index 97ae896edf3b0cf0b48b8217cac0cc6d7176b888..12181668074892c5164908a4de7ea38b10fcdea2 100644
---- a/src/NzbDrone.Core.Test/MediaCoverTests/MediaCoverServiceFixture.cs
-+++ b/src/NzbDrone.Core.Test/MediaCoverTests/MediaCoverServiceFixture.cs
-@@ -1181,19 +1181,20 @@ public void should_release_all_blocked_overflow_producers_when_shutdown_starts()
-                 Subject.Handle(new MovieUpdatedEvent(GivenMovie(7100 + i)));
-             }
- 
--            var blocked = new[]
-+            var blocked = new List<Task>
-             {
--                Task.Run(() => Subject.Handle(new MovieUpdatedEvent(GivenMovie(8000, "https://example.com/old-duplicate")))),
--                Task.Run(() => Subject.Handle(new MovieUpdatedEvent(GivenMovie(8001)))),
--                Task.Run(() => Subject.Handle(new MovieUpdatedEvent(GivenMovie(8000, "https://example.com/new-duplicate"))))
-+                Task.Run(() => Subject.Handle(new MovieUpdatedEvent(GivenMovie(8000, "https://example.com/old-duplicate"))))
-             };
--
--            SpinWait.SpinUntil(() => Subject.MovieCoverQueueTest.BlockedProducerCount == blocked.Length, 5000).Should().BeTrue();
-+            SpinWait.SpinUntil(() => Subject.MovieCoverQueueTest.BlockedProducerCount == 1, 5000).Should().BeTrue();
-+            blocked.Add(Task.Run(() => Subject.Handle(new MovieUpdatedEvent(GivenMovie(8001)))));
-+            SpinWait.SpinUntil(() => Subject.MovieCoverQueueTest.BlockedProducerCount == 2, 5000).Should().BeTrue();
-+            blocked.Add(Task.Run(() => Subject.Handle(new MovieUpdatedEvent(GivenMovie(8000, "https://example.com/new-duplicate")))));
-+            SpinWait.SpinUntil(() => Subject.MovieCoverQueueTest.BlockedProducerCount == 3, 5000).Should().BeTrue();
- 
-             try
-             {
-                 Subject.Handle(new ApplicationShutdownRequested());
--                Task.WaitAll(blocked, 1000).Should().BeTrue();
-+                Task.WaitAll(blocked.ToArray(), 1000).Should().BeTrue();
-                 Subject.MovieCoverQueueTest.BlockedProducerCount.Should().Be(0);
-             }
-             finally
diff --git a/pkgs/by-name/wh/whisparr_3/package.nix b/pkgs/by-name/wh/whisparr_3/package.nix
index ef71b3f118ec..ccb4b23820a6 100644
--- a/pkgs/by-name/wh/whisparr_3/package.nix
+++ b/pkgs/by-name/wh/whisparr_3/package.nix
@@ -16,23 +16,18 @@
 }:
 buildDotnetModule (finalAttrs: {
   pname = "whisparr";
-  version = "3.6.2-release.1727";
+  version = "3.6.4-release.1865";
 
   src = fetchFromGitHub {
     owner = "Whisparr";
     repo = "Whisparr-Eros";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-y/ro1r8ES9cLW2RsljPeIEQCoI0V1dpeDurh/lpMYPY=";
+    hash = "sha256-PCEzbJykKOr3hFzdxB4VMDKhtX89uSdFt/Q2Khvn4Eg=";
   };
 
   __structuredAttrs = true;
   strictDeps = true;
 
-  patches = [
-    # https://github.com/Whisparr/Whisparr-Eros/pull/947
-    ./fix-media-cover-shutdown-test-race.patch
-  ];
-
   postPatch = "mv src/NuGet.config NuGet.Config";
 
   installPath = "${placeholder "out"}/lib/whisparr/bin";
@@ -114,11 +109,9 @@ buildDotnetModule (finalAttrs: {
 
       yarnOfflineCache = fetchYarnDeps {
         yarnLock = "${finalAttrs.src}/yarn.lock";
-        hash = "sha256-nL36qET7Zhej9Ar+69XeK8wRC13fTMN7r34z/7L3KJM=";
+        hash = "sha256-ROqqIz31tnmkpKUZmKsx3FDYzFluUMH5S3srktwcMCM=";
       };
 
-      yarnBuildFlags = [ "--env=production" ];
-
       installPhase = ''
         runHook preInstall
         mv _output/UI $out
