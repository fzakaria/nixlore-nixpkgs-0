From: "PoshPoro" <poshestporo1@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] etterna: Add patch file for replay file location change
Date: Sun, 25 Jan 2026 01:07:03 +0000
Message-ID: <483517.patch.bd5da600ae6d@nixpkgs.nixlore.dev>
In-Reply-To: <483517@nixpkgs.nixlore.dev>
References: <483517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483517/commits/bd5da600ae6da0aa59a7529518ddc28cd8bed31f
X-GitHub-Login: PoshestPoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../et/etterna/0002-change-replay-dirs.patch  | 85 +++++++++++++++++++
 1 file changed, 85 insertions(+)
 create mode 100644 pkgs/by-name/et/etterna/0002-change-replay-dirs.patch

diff --git a/pkgs/by-name/et/etterna/0002-change-replay-dirs.patch b/pkgs/by-name/et/etterna/0002-change-replay-dirs.patch
new file mode 100644
index 000000000000..211891de09f7
--- /dev/null
+++ b/pkgs/by-name/et/etterna/0002-change-replay-dirs.patch
@@ -0,0 +1,85 @@
+diff --git a/src/Etterna/Models/HighScore/Replay.cpp b/src/Etterna/Models/HighScore/Replay.cpp
+index 77e85b7ca0..aa70c42555 100644
+--- a/src/Etterna/Models/HighScore/Replay.cpp
++++ b/src/Etterna/Models/HighScore/Replay.cpp
+@@ -156,7 +156,7 @@ auto
+ Replay::GetNoteData(Steps* pSteps, bool bTransform) -> NoteData
+ {
+ 	if (pSteps == nullptr) {
+-		pSteps = GetSteps();	
++		pSteps = GetSteps();
+ 	}
+ 	if (pSteps != nullptr) {
+ 		auto noteData = pSteps->GetNoteData();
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
+@@ -1409,7 +1409,7 @@ Replay::GeneratePrimitiveVectors() -> bool
+ 			return true;
+ 		}
+ 	}
+-	
++
+ 	if (!LoadInputData()) {
+ 		if (useReprioritizedNoterows) {
+ 			if (!GenerateInputData()) {
+@@ -2900,7 +2900,7 @@ Replay::GenerateInputData() -> bool
+ 			evt.nearestTapNoterow = noterow;
+ 			evt.offsetFromNearest = offset;
+ 			evt.songPositionSeconds = positionSeconds;
+-			
++
+ 			InputDataEvent lift_evt(evt);
+ 			lift_evt.is_press = !lift_evt.is_press;
+ 			lift_evt.songPositionSeconds =
