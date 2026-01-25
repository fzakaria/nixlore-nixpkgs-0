From: "PoshPoro" <poshestporo1@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] etterna: replay dir fix patch
Date: Sun, 25 Jan 2026 01:43:38 +0000
Message-ID: <483528.patch.486b9ab87538@nixpkgs.nixlore.dev>
In-Reply-To: <483528@nixpkgs.nixlore.dev>
References: <483528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483528/commits/486b9ab87538447fc35a65028fe0608091c1b106
X-GitHub-Login: PoshestPoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../et/etterna/0002-replays-dir-fix.patch     | 58 +++++++++++++++++++
 pkgs/by-name/et/etterna/package.nix           |  1 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/et/etterna/0002-replays-dir-fix.patch

diff --git a/pkgs/by-name/et/etterna/0002-replays-dir-fix.patch b/pkgs/by-name/et/etterna/0002-replays-dir-fix.patch
new file mode 100644
index 000000000000..a82fde9476bb
--- /dev/null
+++ b/pkgs/by-name/et/etterna/0002-replays-dir-fix.patch
@@ -0,0 +1,58 @@
+diff --git a/src/Etterna/Models/HighScore/Replay.cpp b/src/Etterna/Models/HighScore/Replay.cpp
+index 77e85b7ca0..1375e59142 100644
+--- a/src/Etterna/Models/HighScore/Replay.cpp
++++ b/src/Etterna/Models/HighScore/Replay.cpp
+@@ -344,7 +344,7 @@ Replay::WriteReplayData() -> bool
+ 		return false;
+ 	}
+ 
+-	const auto path = FULL_REPLAY_DIR + scoreKey;
++	const auto path = FILEMAN->ResolvePath(FULL_REPLAY_DIR + scoreKey);
+ 
+ 	std::ofstream fileStream(path, std::ios::binary);
+ 	if (!fileStream) {
+@@ -412,7 +412,7 @@ Replay::WriteInputData() -> bool
+ 		SetHighScoreMods();
+ 	}
+ 
+-	const auto path = INPUT_DATA_DIR + scoreKey;
++	const auto path = FILEMAN->ResolvePath(INPUT_DATA_DIR + scoreKey);
+ 	const auto path_z = path + "z";
+ 
+ 	std::ofstream fileStream(path, std::ios::binary);
+@@ -566,7 +566,7 @@ Replay::LoadInputData(const std::string& replayDir) -> bool
+ 		return loadResultInputData;
+ 	}
+ 
+-	const auto path = replayDir + scoreKey;
++	const auto path = FILEMAN->ResolvePath(replayDir + scoreKey);
+ 	const auto path_z = path + "z";
+ 	std::vector<InputDataEvent> readInputs;
+ 	std::vector<HoldReplayResult> vHoldReplayDataVector;
+@@ -827,7 +827,7 @@ Replay::LoadReplayDataBasic(const std::string& replayDir) -> bool
+ 	std::string profiledir;
+ 	std::vector<int> vNoteRowVector;
+ 	std::vector<float> vOffsetVector;
+-	const auto path = replayDir + scoreKey;
++	const auto path = FILEMAN->ResolvePath(replayDir + scoreKey);
+ 
+ 	std::ifstream fileStream(path, std::ios::binary);
+ 	std::string line;
+@@ -917,7 +917,7 @@ Replay::LoadReplayDataFull(const std::string& replayDir) -> bool
+ 	std::vector<int> vTrackVector;
+ 	std::vector<TapNoteType> vTapNoteTypeVector;
+ 	std::vector<HoldReplayResult> vHoldReplayDataVector;
+-	const auto path = replayDir + scoreKey;
++	const auto path = FILEMAN->ResolvePath(replayDir + scoreKey);
+ 
+ 	std::ifstream fileStream(path, std::ios::binary);
+ 	std::string line;
+@@ -1050,7 +1050,7 @@ Replay::LoadOnlineDataFromDisk(const std::string& replayDir) -> bool
+ 	std::vector<int> tracks;
+ 	std::vector<int> rows;
+ 	std::vector<TapNoteType> types;
+-	const auto path = replayDir + scoreKey;
++	const auto path = FILEMAN->ResolvePath(replayDir + scoreKey);
+ 
+ 	std::ifstream fileStream(path, std::ios::binary);
+ 
diff --git a/pkgs/by-name/et/etterna/package.nix b/pkgs/by-name/et/etterna/package.nix
index 842495a98dab..285149027009 100644
--- a/pkgs/by-name/et/etterna/package.nix
+++ b/pkgs/by-name/et/etterna/package.nix
@@ -32,6 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     # https://github.com/etternagame/etterna/pull/1396
     ./0001-Add-aarch64-linux-support.patch
+    ./0002-replays-dir-fix.patch
   ];
 
   nativeBuildInputs = [
