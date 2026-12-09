From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] dxvk_1: rework patches
Date: Wed, 09 Dec 2026 18:41:36 +0000
Message-ID: <599963.patch.7fa4e24e8162@nixpkgs.nixlore.dev>
In-Reply-To: <599963@nixpkgs.nixlore.dev>
References: <599963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599963/commits/7fa4e24e8162216b43ffeaae110d386ad50d3dac
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Move patches to a `patches` folder;
- Drop thread primitives patch; and
- Update compatibility patch for compatibility with KosmicKrisp.
---
 .../dx/dxvk_1/darwin-dxvk-compat.patch        |  48 -----
 .../dx/dxvk_1/darwin-thread-primitives.patch  | 186 ------------------
 pkgs/by-name/dx/dxvk_1/gcc14-compat.patch     |  30 ---
 pkgs/by-name/dx/dxvk_1/package.nix            |  11 +-
 .../dx/dxvk_1/patches/0001-gcc14-compat.patch |  30 +++
 .../patches/0002-darwin-dxvk-compat.patch     |  63 ++++++
 6 files changed, 97 insertions(+), 271 deletions(-)
 delete mode 100644 pkgs/by-name/dx/dxvk_1/darwin-dxvk-compat.patch
 delete mode 100644 pkgs/by-name/dx/dxvk_1/darwin-thread-primitives.patch
 delete mode 100644 pkgs/by-name/dx/dxvk_1/gcc14-compat.patch
 create mode 100644 pkgs/by-name/dx/dxvk_1/patches/0001-gcc14-compat.patch
 create mode 100644 pkgs/by-name/dx/dxvk_1/patches/0002-darwin-dxvk-compat.patch

diff --git a/pkgs/by-name/dx/dxvk_1/darwin-dxvk-compat.patch b/pkgs/by-name/dx/dxvk_1/darwin-dxvk-compat.patch
deleted file mode 100644
index 99833a020cda..000000000000
--- a/pkgs/by-name/dx/dxvk_1/darwin-dxvk-compat.patch
+++ /dev/null
@@ -1,48 +0,0 @@
-diff --git a/src/d3d11/d3d11_device.cpp b/src/d3d11/d3d11_device.cpp
-index 09f3559a..215787f9 100644
---- a/src/d3d11/d3d11_device.cpp
-+++ b/src/d3d11/d3d11_device.cpp
-@@ -801,8 +801,12 @@ namespace dxvk {
-     InitReturnPtr(ppGeometryShader);
-     D3D11CommonShader module;
-
--    if (!m_dxvkDevice->features().extTransformFeedback.transformFeedback)
--      return DXGI_ERROR_INVALID_CALL;
-+    if (!m_dxvkDevice->features().extTransformFeedback.transformFeedback) {
-+        Logger::err(
-+                 "D3D11: CreateGeometryShaderWithStreamOutput:"
-+                 "\n  Transform feedback not supported by device");
-+        return S_OK;
-+    }
-
-     // Zero-init some counterss so that we can increment
-     // them while walking over the stream output entries
-@@ -1920,7 +1924,7 @@ namespace dxvk {
-     DxvkDeviceFeatures supported = adapter->features();
-     DxvkDeviceFeatures enabled   = {};
-
--    enabled.core.features.geometryShader                          = VK_TRUE;
-+    enabled.core.features.geometryShader                          = supported.core.features.geometryShader;
-     enabled.core.features.robustBufferAccess                      = VK_TRUE;
-     enabled.core.features.shaderStorageImageWriteWithoutFormat    = VK_TRUE;
-     enabled.core.features.depthBounds                             = supported.core.features.depthBounds;
-@@ -1951,7 +1955,7 @@ namespace dxvk {
-       enabled.core.features.sampleRateShading                     = VK_TRUE;
-       enabled.core.features.samplerAnisotropy                     = supported.core.features.samplerAnisotropy;
-       enabled.core.features.shaderClipDistance                    = VK_TRUE;
--      enabled.core.features.shaderCullDistance                    = VK_TRUE;
-+      enabled.core.features.shaderCullDistance                    = supported.core.features.shaderCullDistance;
-       enabled.core.features.textureCompressionBC                  = VK_TRUE;
-       enabled.extDepthClipEnable.depthClipEnable                  = supported.extDepthClipEnable.depthClipEnable;
-       enabled.extHostQueryReset.hostQueryReset                    = VK_TRUE;
-@@ -1971,8 +1975,8 @@ namespace dxvk {
-       enabled.core.features.logicOp                               = supported.core.features.logicOp;
-       enabled.core.features.shaderImageGatherExtended             = VK_TRUE;
-       enabled.core.features.variableMultisampleRate               = supported.core.features.variableMultisampleRate;
--      enabled.extTransformFeedback.transformFeedback              = VK_TRUE;
--      enabled.extTransformFeedback.geometryStreams                = VK_TRUE;
-+      enabled.extTransformFeedback.transformFeedback              = supported.extTransformFeedback.transformFeedback;
-+      enabled.extTransformFeedback.geometryStreams                = supported.extTransformFeedback.geometryStreams;
-     }
-
-     if (featureLevel >= D3D_FEATURE_LEVEL_10_1) {
diff --git a/pkgs/by-name/dx/dxvk_1/darwin-thread-primitives.patch b/pkgs/by-name/dx/dxvk_1/darwin-thread-primitives.patch
deleted file mode 100644
index c008099407c5..000000000000
--- a/pkgs/by-name/dx/dxvk_1/darwin-thread-primitives.patch
+++ /dev/null
@@ -1,186 +0,0 @@
-diff --git a/src/util/thread.h b/src/util/thread.h
-index 28aeca8a..db5c9913 100644
---- a/src/util/thread.h
-+++ b/src/util/thread.h
-@@ -149,178 +149,8 @@ namespace dxvk {
-     }
-   }
- 
--
--  /**
--   * \brief SRW-based mutex implementation
--   *
--   * Drop-in replacement for \c std::mutex that uses Win32
--   * SRW locks, which are implemented with \c futex in wine.
--   */
--  class mutex {
--
--  public:
--
--    using native_handle_type = PSRWLOCK;
--
--    mutex() { }
--
--    mutex(const mutex&) = delete;
--    mutex& operator = (const mutex&) = delete;
--
--    void lock() {
--      AcquireSRWLockExclusive(&m_lock);
--    }
--
--    void unlock() {
--      ReleaseSRWLockExclusive(&m_lock);
--    }
--
--    bool try_lock() {
--      return TryAcquireSRWLockExclusive(&m_lock);
--    }
--
--    native_handle_type native_handle() {
--      return &m_lock;
--    }
--
--  private:
--
--    SRWLOCK m_lock = SRWLOCK_INIT;
--
--  };
--
--
--  /**
--   * \brief Recursive mutex implementation
--   *
--   * Drop-in replacement for \c std::recursive_mutex that
--   * uses Win32 critical sections.
--   */
--  class recursive_mutex {
--
--  public:
--
--    using native_handle_type = PCRITICAL_SECTION;
--
--    recursive_mutex() {
--      InitializeCriticalSection(&m_lock);
--    }
--
--    ~recursive_mutex() {
--      DeleteCriticalSection(&m_lock);
--    }
--
--    recursive_mutex(const recursive_mutex&) = delete;
--    recursive_mutex& operator = (const recursive_mutex&) = delete;
--
--    void lock() {
--      EnterCriticalSection(&m_lock);
--    }
--
--    void unlock() {
--      LeaveCriticalSection(&m_lock);
--    }
--
--    bool try_lock() {
--      return TryEnterCriticalSection(&m_lock);
--    }
--
--    native_handle_type native_handle() {
--      return &m_lock;
--    }
--
--  private:
--
--    CRITICAL_SECTION m_lock;
--
--  };
--
--
--  /**
--   * \brief SRW-based condition variable implementation
--   *
--   * Drop-in replacement for \c std::condition_variable that
--   * uses Win32 condition variables on SRW locks.
--   */
--  class condition_variable {
--
--  public:
--
--    using native_handle_type = PCONDITION_VARIABLE;
--
--    condition_variable() {
--      InitializeConditionVariable(&m_cond);
--    }
--
--    condition_variable(condition_variable&) = delete;
--
--    condition_variable& operator = (condition_variable&) = delete;
--
--    void notify_one() {
--      WakeConditionVariable(&m_cond);
--    }
--
--    void notify_all() {
--      WakeAllConditionVariable(&m_cond);
--    }
--
--    void wait(std::unique_lock<dxvk::mutex>& lock) {
--      auto srw = lock.mutex()->native_handle();
--      SleepConditionVariableSRW(&m_cond, srw, INFINITE, 0);
--    }
--
--    template<typename Predicate>
--    void wait(std::unique_lock<dxvk::mutex>& lock, Predicate pred) {
--      while (!pred())
--        wait(lock);
--    }
--
--    template<typename Clock, typename Duration>
--    std::cv_status wait_until(std::unique_lock<dxvk::mutex>& lock, const std::chrono::time_point<Clock, Duration>& time) {
--      auto now = Clock::now();
--
--      return (now < time)
--        ? wait_for(lock, now - time)
--        : std::cv_status::timeout;
--    }
--
--    template<typename Clock, typename Duration, typename Predicate>
--    bool wait_until(std::unique_lock<dxvk::mutex>& lock, const std::chrono::time_point<Clock, Duration>& time, Predicate pred) {
--      if (pred())
--        return true;
--
--      auto now = Clock::now();
--      return now < time && wait_for(lock, now - time, pred);
--    }
--
--    template<typename Rep, typename Period>
--    std::cv_status wait_for(std::unique_lock<dxvk::mutex>& lock, const std::chrono::duration<Rep, Period>& timeout) {
--      auto ms = std::chrono::duration_cast<std::chrono::milliseconds>(timeout);
--      auto srw = lock.mutex()->native_handle();
--
--      return SleepConditionVariableSRW(&m_cond, srw, ms.count(), 0)
--        ? std::cv_status::no_timeout
--        : std::cv_status::timeout;
--    }
--
--    template<typename Rep, typename Period, typename Predicate>
--    bool wait_for(std::unique_lock<dxvk::mutex>& lock, const std::chrono::duration<Rep, Period>& timeout, Predicate pred) {
--      bool result = pred();
--
--      if (!result && wait_for(lock, timeout) == std::cv_status::no_timeout)
--        result = pred();
--
--      return result;
--    }
--
--    native_handle_type native_handle() {
--      return &m_cond;
--    }
--
--  private:
--
--    CONDITION_VARIABLE m_cond;
--
--  };
-+  using mutex = std::mutex;
-+  using recursive_mutex = std::recursive_mutex;
-+  using condition_variable = std::condition_variable;
- 
- }
diff --git a/pkgs/by-name/dx/dxvk_1/gcc14-compat.patch b/pkgs/by-name/dx/dxvk_1/gcc14-compat.patch
deleted file mode 100644
index ca7bb168b7cf..000000000000
--- a/pkgs/by-name/dx/dxvk_1/gcc14-compat.patch
+++ /dev/null
@@ -1,30 +0,0 @@
-diff --git a/src/d3d10/d3d10_interfaces.h b/src/d3d10/d3d10_interfaces.h
-index aa028ab575..99f1dc4567 100644
---- a/src/d3d10/d3d10_interfaces.h
-+++ b/src/d3d10/d3d10_interfaces.h
-@@ -1,9 +1,3 @@
- #pragma once
- 
- #include "d3d10_include.h"
--
--#ifdef _MSC_VER
--struct __declspec(uuid("0803425a-57f5-4dd6-9465-a87570834a08")) ID3D10StateBlock;
--#else
--__CRT_UUID_DECL(ID3D10StateBlock, 0x0803425a,0x57f5,0x4dd6,0x94,0x65,0xa8,0x75,0x70,0x83,0x4a,0x08);
--#endif
-diff --git a/src/d3d9/d3d9_include.h b/src/d3d9/d3d9_include.h
-index 21dadb942d..ae06b15371 100644
---- a/src/d3d9/d3d9_include.h
-+++ b/src/d3d9/d3d9_include.h
-@@ -80,11 +80,6 @@
- 
- // MinGW headers are broken. Who'dve guessed?
- #ifndef _MSC_VER
--typedef struct _D3DDEVINFO_RESOURCEMANAGER
--{
--  char dummy;
--} D3DDEVINFO_RESOURCEMANAGER, * LPD3DDEVINFO_RESOURCEMANAGER;
--
- #ifndef __WINE__
- extern "C" WINUSERAPI WINBOOL WINAPI SetProcessDPIAware(VOID);
- #endif
diff --git a/pkgs/by-name/dx/dxvk_1/package.nix b/pkgs/by-name/dx/dxvk_1/package.nix
index 889a037eb501..756477063053 100644
--- a/pkgs/by-name/dx/dxvk_1/package.nix
+++ b/pkgs/by-name/dx/dxvk_1/package.nix
@@ -29,15 +29,12 @@ stdenv.mkDerivation (finalAttrs: {
       hash = "sha256-tTAsQOMAazgH/6laLNTuG2lki257VUR9EBivnD4vCuY=";
     })
     # Fixes errors building with GCC 14.
-    ./gcc14-compat.patch
+    ./patches/0001-gcc14-compat.patch
   ]
   ++ lib.optionals enableMoltenVKCompat [
-    # Patch DXVK to work with MoltenVK even though it doesn’t support some required features.
-    # Some games work poorly (particularly Unreal Engine 4 games), but others work pretty well.
-    ./darwin-dxvk-compat.patch
-    # Use synchronization primitives from the C++ standard library to avoid deadlocks on Darwin.
-    # See: https://www.reddit.com/r/macgaming/comments/t8liua/comment/hzsuce9/
-    ./darwin-thread-primitives.patch
+  ++ lib.optionals enableDarwinCompat [
+    # Patch DXVK to work with KosmicKrisp even though it doesn’t support some required features.
+    ./patches/0002-darwin-dxvk-compat.patch
   ];
 
   strictDeps = true;
diff --git a/pkgs/by-name/dx/dxvk_1/patches/0001-gcc14-compat.patch b/pkgs/by-name/dx/dxvk_1/patches/0001-gcc14-compat.patch
new file mode 100644
index 000000000000..ca7bb168b7cf
--- /dev/null
+++ b/pkgs/by-name/dx/dxvk_1/patches/0001-gcc14-compat.patch
@@ -0,0 +1,30 @@
+diff --git a/src/d3d10/d3d10_interfaces.h b/src/d3d10/d3d10_interfaces.h
+index aa028ab575..99f1dc4567 100644
+--- a/src/d3d10/d3d10_interfaces.h
++++ b/src/d3d10/d3d10_interfaces.h
+@@ -1,9 +1,3 @@
+ #pragma once
+ 
+ #include "d3d10_include.h"
+-
+-#ifdef _MSC_VER
+-struct __declspec(uuid("0803425a-57f5-4dd6-9465-a87570834a08")) ID3D10StateBlock;
+-#else
+-__CRT_UUID_DECL(ID3D10StateBlock, 0x0803425a,0x57f5,0x4dd6,0x94,0x65,0xa8,0x75,0x70,0x83,0x4a,0x08);
+-#endif
+diff --git a/src/d3d9/d3d9_include.h b/src/d3d9/d3d9_include.h
+index 21dadb942d..ae06b15371 100644
+--- a/src/d3d9/d3d9_include.h
++++ b/src/d3d9/d3d9_include.h
+@@ -80,11 +80,6 @@
+ 
+ // MinGW headers are broken. Who'dve guessed?
+ #ifndef _MSC_VER
+-typedef struct _D3DDEVINFO_RESOURCEMANAGER
+-{
+-  char dummy;
+-} D3DDEVINFO_RESOURCEMANAGER, * LPD3DDEVINFO_RESOURCEMANAGER;
+-
+ #ifndef __WINE__
+ extern "C" WINUSERAPI WINBOOL WINAPI SetProcessDPIAware(VOID);
+ #endif
diff --git a/pkgs/by-name/dx/dxvk_1/patches/0002-darwin-dxvk-compat.patch b/pkgs/by-name/dx/dxvk_1/patches/0002-darwin-dxvk-compat.patch
new file mode 100644
index 000000000000..801b2fb064ef
--- /dev/null
+++ b/pkgs/by-name/dx/dxvk_1/patches/0002-darwin-dxvk-compat.patch
@@ -0,0 +1,63 @@
+diff --git a/src/d3d11/d3d11_device.cpp b/src/d3d11/d3d11_device.cpp
+index 3dcad9baf8..12d88e04a3 100644
+--- a/src/d3d11/d3d11_device.cpp
++++ b/src/d3d11/d3d11_device.cpp
+@@ -802,8 +802,12 @@
+     InitReturnPtr(ppGeometryShader);
+     D3D11CommonShader module;
+ 
+-    if (!m_dxvkDevice->features().extTransformFeedback.transformFeedback)
+-      return DXGI_ERROR_INVALID_CALL;
++    if (!m_dxvkDevice->features().extTransformFeedback.transformFeedback) {
++        Logger::err(
++                 "D3D11: CreateGeometryShaderWithStreamOutput:"
++                 "\n  Transform feedback not supported by device");
++        return S_OK;
++    }
+ 
+     // Zero-init some counterss so that we can increment
+     // them while walking over the stream output entries
+@@ -1930,7 +1934,7 @@
+     DxvkDeviceFeatures supported = adapter->features();
+     DxvkDeviceFeatures enabled   = {};
+ 
+-    enabled.core.features.geometryShader                          = VK_TRUE;
++    enabled.core.features.geometryShader                          = supported.core.features.geometryShader;
+     enabled.core.features.robustBufferAccess                      = VK_TRUE;
+     enabled.core.features.shaderStorageImageWriteWithoutFormat    = VK_TRUE;
+     enabled.core.features.depthBounds                             = supported.core.features.depthBounds;
+@@ -1958,12 +1962,12 @@
+     if (featureLevel >= D3D_FEATURE_LEVEL_9_1) {
+       enabled.core.features.depthClamp                            = VK_TRUE;
+       enabled.core.features.depthBiasClamp                        = VK_TRUE;
+-      enabled.core.features.fillModeNonSolid                      = VK_TRUE;
++      enabled.core.features.fillModeNonSolid                      = supported.core.features.fillModeNonSolid;
+       enabled.core.features.pipelineStatisticsQuery               = supported.core.features.pipelineStatisticsQuery;
+       enabled.core.features.sampleRateShading                     = VK_TRUE;
+       enabled.core.features.samplerAnisotropy                     = supported.core.features.samplerAnisotropy;
+       enabled.core.features.shaderClipDistance                    = VK_TRUE;
+-      enabled.core.features.shaderCullDistance                    = VK_TRUE;
++      enabled.core.features.shaderCullDistance                    = supported.core.features.shaderCullDistance;
+       enabled.core.features.textureCompressionBC                  = VK_TRUE;
+       enabled.extDepthClipEnable.depthClipEnable                  = supported.extDepthClipEnable.depthClipEnable;
+       enabled.extHostQueryReset.hostQueryReset                    = VK_TRUE;
+@@ -1983,8 +1987,8 @@
+       enabled.core.features.logicOp                               = supported.core.features.logicOp;
+       enabled.core.features.shaderImageGatherExtended             = VK_TRUE;
+       enabled.core.features.variableMultisampleRate               = supported.core.features.variableMultisampleRate;
+-      enabled.extTransformFeedback.transformFeedback              = VK_TRUE;
+-      enabled.extTransformFeedback.geometryStreams                = VK_TRUE;
++      enabled.extTransformFeedback.transformFeedback              = supported.extTransformFeedback.transformFeedback;
++      enabled.extTransformFeedback.geometryStreams                = supported.extTransformFeedback.geometryStreams;
+     }
+     
+     if (featureLevel >= D3D_FEATURE_LEVEL_10_1) {
+@@ -1999,7 +2003,7 @@
+       enabled.core.features.shaderFloat64                         = supported.core.features.shaderFloat64;
+       enabled.core.features.shaderInt64                           = supported.core.features.shaderInt64;
+       enabled.core.features.shaderStorageImageReadWithoutFormat   = supported.core.features.shaderStorageImageReadWithoutFormat;
+-      enabled.core.features.tessellationShader                    = VK_TRUE;
++      enabled.core.features.tessellationShader                    = supported.core.features.tessellationShader;
+     }
+     
+     if (featureLevel >= D3D_FEATURE_LEVEL_11_1) {
