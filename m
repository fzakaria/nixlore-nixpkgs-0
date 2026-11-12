From: "Naxdy" <naxdy@naxdy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] linphonePackages.linphone-desktop: 6.2.0 -> 6.2.4
Date: Thu, 12 Nov 2026 16:19:55 +0000
Message-ID: <587260.patch.eafcedd07326@nixpkgs.nixlore.dev>
In-Reply-To: <587260@nixpkgs.nixlore.dev>
References: <587260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587260/commits/eafcedd07326d01871ded1c8196438b2f0ea464f
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linphone/linphone-desktop/default.nix            | 12 +++++-------
 .../linphone-desktop/record-in-wav-format.patch      |  7 ++++---
 2 files changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/linphone/linphone-desktop/default.nix b/pkgs/applications/networking/instant-messengers/linphone/linphone-desktop/default.nix
index 0be31b94af5a..f2e5f176e2e2 100644
--- a/pkgs/applications/networking/instant-messengers/linphone/linphone-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/linphone/linphone-desktop/default.nix
@@ -9,7 +9,7 @@
   boost,
   cmake,
   doxygen,
-  fetchFromGitLab,
+  fetchFromGitHub,
   lib,
   liblinphone,
   lime,
@@ -42,15 +42,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "linphone-desktop";
-  version = "6.2.0";
+  version = "6.2.4";
 
-  src = fetchFromGitLab {
-    domain = "gitlab.linphone.org";
-    owner = "public";
-    group = "BC";
+  src = fetchFromGitHub {
+    owner = "BelledonneCommunications";
     repo = "linphone-desktop";
     tag = finalAttrs.version;
-    hash = "sha256-JtNYeMu174afzuWSVIuLyI5M16iC5XGr2qTcTsixRg8=";
+    hash = "sha256-cWwnMmrLsN0R7hxwhuIosuSeIZL9vi68F/5ImwObuDM=";
   };
 
   patches = [
diff --git a/pkgs/applications/networking/instant-messengers/linphone/linphone-desktop/record-in-wav-format.patch b/pkgs/applications/networking/instant-messengers/linphone/linphone-desktop/record-in-wav-format.patch
index b32a05f3257e..ca1da20a4b3c 100644
--- a/pkgs/applications/networking/instant-messengers/linphone/linphone-desktop/record-in-wav-format.patch
+++ b/pkgs/applications/networking/instant-messengers/linphone/linphone-desktop/record-in-wav-format.patch
@@ -2,15 +2,16 @@ diff --git a/Linphone/model/call/CallModel.cpp b/Linphone/model/call/CallModel.c
 index 366bbe86f..7bac43ad5 100644
 --- a/Linphone/model/call/CallModel.cpp
 +++ b/Linphone/model/call/CallModel.cpp
-@@ -56,7 +56,7 @@ void CallModel::accept(bool withVideo) {
+@@ -64,7 +64,7 @@ std::shared_ptr<linphone::CallParams> CallModel::createAcceptParams(const std::s
+ 	auto params = core->createCallParams(call);
  	params->setRecordFile(
  	    Paths::getCapturesDirPath()
- 	        .append(Utils::generateSavedFilename(QString::fromStdString(mMonitor->getToAddress()->getUsername()), ""))
+ 	        .append(Utils::generateSavedFilename(QString::fromStdString(call->getToAddress()->getUsername()), ""))
 -	        .append(".mkv")
 +	        .append(".wav")
  	        .toStdString());
  	// Answer with local call address.
- 	auto localAddress = mMonitor->getCallLog()->getLocalAddress();
+ 	auto localAddress = call->getCallLog()->getLocalAddress();
 diff --git a/Linphone/model/recorder/RecorderModel.cpp b/Linphone/model/recorder/RecorderModel.cpp
 index 7883ed150..1b1820620 100644
 --- a/Linphone/model/recorder/RecorderModel.cpp
