From: "xxxxdc" <x2357110169@163.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gokapi: backport CVE-2026-138383
Date: Tue, 08 Dec 2026 06:08:05 +0000
Message-ID: <599078.patch.e24f5243cc3f@nixpkgs.nixlore.dev>
In-Reply-To: <599078@nixpkgs.nixlore.dev>
References: <599078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599078/commits/e24f5243cc3f4c625dc30c5bcfa1af4bcac9da54
X-GitHub-Login: xxxxdc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/go/gokapi/CVE-2026-138383.patch | 43 ++++++++++++++++++++
 pkgs/by-name/go/gokapi/package.nix           |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/go/gokapi/CVE-2026-138383.patch

diff --git a/pkgs/by-name/go/gokapi/CVE-2026-138383.patch b/pkgs/by-name/go/gokapi/CVE-2026-138383.patch
new file mode 100644
index 000000000000..0cbafca4b6af
--- /dev/null
+++ b/pkgs/by-name/go/gokapi/CVE-2026-138383.patch
@@ -0,0 +1,43 @@
+diff --git a/internal/webserver/api/Api.go b/internal/webserver/api/Api.go
+--- a/internal/webserver/api/Api.go
++++ b/internal/webserver/api/Api.go
+@@ -436,6 +436,14 @@
+ 		sendError(w, status, errorCode, errorMsg)
+ 		return
+ 	}
++	maxUpload := getUploadRequestMaxSizeMb(fileRequest, user)
++	statusCode, errorCode, errString := processNewChunk(w, request, maxUpload, fileRequest.Id)
++	if statusCode != http.StatusOK {
++		sendError(w, statusCode, errorCode, errString)
++	}
++}
++
++func getUploadRequestMaxSizeMb(fileRequest models.FileRequest, user models.User) int {
+ 	maxUpload := configuration.Get().MaxFileSizeMB
+ 	if !user.IsAdmin() && configuration.GetEnvironment().MaxSizeGuestUploadMb != 0 {
+ 		maxUpload = min(maxUpload, configuration.GetEnvironment().MaxSizeGuestUploadMb)
+@@ -443,10 +451,7 @@
+ 	if !fileRequest.IsUnlimitedSize() {
+ 		maxUpload = min(maxUpload, fileRequest.MaxSize)
+ 	}
+-	statusCode, errorCode, errString := processNewChunk(w, request, maxUpload, fileRequest.Id)
+-	if statusCode != http.StatusOK {
+-		sendError(w, statusCode, errorCode, errString)
+-	}
++	return maxUpload
+ }
+ 
+ func checkFileRequestAndApiKey(fileRequestId, apiKey string) (models.FileRequest, bool, int, int, string) {
+@@ -532,6 +537,12 @@
+ 	uploadParams := fileupload.CreateUploadConfig(0,
+ 		0, "", true, true,
+ 		false, request.FileSize, fileRequest.Id)
++
++	maxUpload := getUploadRequestMaxSizeMb(fileRequest, user)
++	if int64(maxUpload)*1024*1024 < uploadParams.RealSize {
++		sendError(w, http.StatusBadRequest, errorcodes.FileTooLarge, storage.ErrorFileTooLarge.Error())
++		return
++	}
+ 	if request.IsNonBlocking {
+ 		go doBlockingPartCompleteChunk(nil, request.Uuid, request.FileHeader, user, uploadParams)
+ 		_, _ = io.WriteString(w, "{\"result\":\"OK\"}")
diff --git a/pkgs/by-name/go/gokapi/package.nix b/pkgs/by-name/go/gokapi/package.nix
index 1c2ac8fdcbc1..81e1ba4fa589 100644
--- a/pkgs/by-name/go/gokapi/package.nix
+++ b/pkgs/by-name/go/gokapi/package.nix
@@ -18,6 +18,8 @@ buildGoModule (finalAttrs: {
     hash = "sha256-N9rV8/IJy4eMwdXXh+7z3raPcalSFUWP7EwN84tfbk8=";
   };
 
+  patches = [ ./CVE-2026-138383.patch ];
+
   vendorHash = "sha256-oZyZD4kPqgSIaphXRyXVzY+8gYd7kpWAAo1cfiE1ln8=";
 
   proxyVendor = true;
