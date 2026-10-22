From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openmvs: fix crash when logging CUDA errors without a GPU
Date: Thu, 22 Oct 2026 15:17:55 +0000
Message-ID: <577422.patch.34a7fda13473@nixpkgs.nixlore.dev>
In-Reply-To: <577422@nixpkgs.nixlore.dev>
References: <577422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577422/commits/34a7fda134730556f19f9cf7e46ca1c7424a4c73
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cuGetErrorName and cuGetErrorString leave their out-parameters
untouched when they fail, as they do with the CUDA driver stub on
machines without a GPU. openMVS then logs uninitialized pointers and
crashes in initDevice before it can fall back to the CPU. Initialize
the strings.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/op/openmvs/package.nix           |  7 ++++++
 .../op/openmvs/report-cuda-error-uninit.patch | 25 +++++++++++++++++++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/op/openmvs/report-cuda-error-uninit.patch

diff --git a/pkgs/by-name/op/openmvs/package.nix b/pkgs/by-name/op/openmvs/package.nix
index 3a089ae20a08..fe0d3e83d1cb 100644
--- a/pkgs/by-name/op/openmvs/package.nix
+++ b/pkgs/by-name/op/openmvs/package.nix
@@ -41,6 +41,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-0tL2tqHYBQMGL9k+NqTUxieWuDP3YB6X9DcXYnlGWWg=";
   };
 
+  patches = [
+    # Without a GPU, logging a CUDA error dereferences uninitialized strings and crashes instead of
+    # falling back to the CPU.
+    # https://github.com/cdcseacave/openMVS/pull/1316
+    ./report-cuda-error-uninit.patch
+  ];
+
   postPatch = ''
     substituteInPlace CMakeLists.txt --replace-fail \
       'FIND_PACKAGE(Boost REQUIRED COMPONENTS iostreams program_options system serialization OPTIONAL_COMPONENTS ''${Boost_EXTRA_COMPONENTS})' \
diff --git a/pkgs/by-name/op/openmvs/report-cuda-error-uninit.patch b/pkgs/by-name/op/openmvs/report-cuda-error-uninit.patch
new file mode 100644
index 000000000000..be57efafff72
--- /dev/null
+++ b/pkgs/by-name/op/openmvs/report-cuda-error-uninit.patch
@@ -0,0 +1,25 @@
+Initialize the CUDA error name and description before logging them.
+
+cuGetErrorName and cuGetErrorString leave their out-parameters untouched when
+they fail, as they do with the CUDA driver stub (CUDA_ERROR_STUB_LIBRARY) on
+machines without a GPU. __reportCudaError then passes uninitialized pointers to
+printf, which crashes (e.g. in initDevice, before the CPU fallback is reached).
+
+--- a/libs/Common/UtilCUDA.h
++++ b/libs/Common/UtilCUDA.h
+@@ -54,10 +54,13 @@
+ inline CUresult __reportCudaError(CUresult result, LPCSTR errorMessage) {
+ 	if (result == CUDA_SUCCESS)
+ 		return CUDA_SUCCESS;
++	// the out-parameters are left untouched on failure (e.g. CUDA_ERROR_STUB_LIBRARY)
+ 	LPCSTR szName;
+-	cuGetErrorName(result, &szName);
++	if (cuGetErrorName(result, &szName) != CUDA_SUCCESS)
++		szName = "unknown";
+ 	LPCSTR szError;
+-	cuGetErrorString(result, &szError);
++	if (cuGetErrorString(result, &szError) != CUDA_SUCCESS)
++		szError = "unknown error";
+ 	#ifdef _DEBUG
+ 	VERBOSE("CUDA error at %s:%d: %s (%s (code %d) - %s)", __FILE__, __LINE__, errorMessage, szName, static_cast<unsigned>(result), szError);
+ 	#else
