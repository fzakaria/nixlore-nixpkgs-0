From: "flyingpeakock" <flyingpeakock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qt5.qtwebengine
Date: Thu, 01 Jan 2026 23:04:09 +0000
Message-ID: <475938.c3704210385@nixpkgs.nixlore.dev>
In-Reply-To: <475938@nixpkgs.nixlore.dev>
References: <475938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475938#issuecomment-3704210385
X-GitHub-Login: flyingpeakock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've patched the perfetto files by adding `#include <cstdint>` in some places but now I'm getting the following errors
```
In file included from ./../../3rdparty/chromium/base/task/thread_pool.cc:5,
                 from gen/base/base_jumbo_26.cc:5:
../../3rdparty/chromium/base/task/thread_pool.h:18:6: warning: elaborated-type-specifier for a scoped enum must not use the 'class' keyword
   18 | enum class TaskPriority : uint8_t;
      | ~~~~ ^~~~~
      |      -----
../../3rdparty/chromium/base/task/thread_pool.h:18:25: error: found ':' in nested-name-specifier, expected '::'
   18 | enum class TaskPriority : uint8_t;
      |                         ^
      |                         ::
../../3rdparty/chromium/base/task/thread_pool.h:18:12: error: 'TaskPriority' has not been declared
   18 | enum class TaskPriority : uint8_t;
      |            ^~~~~~~~~~~~
../../3rdparty/chromium/base/task/thread_pool.h:19:6: warning: elaborated-type-specifier for a scoped enum must not use the 'class' keyword
   19 | enum class TaskShutdownBehavior : uint8_t;
      | ~~~~ ^~~~~
      |      -----
../../3rdparty/chromium/base/task/thread_pool.h:19:33: error: found ':' in nested-name-specifier, expected '::'
   19 | enum class TaskShutdownBehavior : uint8_t;
      |                                 ^
      |                                 ::
../../3rdparty/chromium/base/task/thread_pool.h:19:12: error: 'TaskShutdownBehavior' has not been declared
   19 | enum class TaskShutdownBehavior : uint8_t;
      |            ^~~~~~~~~~~~~~~~~~~~
../../3rdparty/chromium/base/task/thread_pool.h:20:6: warning: elaborated-type-specifier for a scoped enum must not use the 'class' keyword
   20 | enum class ThreadPolicy : uint8_t;
      | ~~~~ ^~~~~
      |      -----
../../3rdparty/chromium/base/task/thread_pool.h:20:25: error: found ':' in nested-name-specifier, expected '::'
   20 | enum class ThreadPolicy : uint8_t;
      |                         ^
      |                         ::
../../3rdparty/chromium/base/task/thread_pool.h:20:12: error: 'ThreadPolicy' has not been declared
   20 | enum class ThreadPolicy : uint8_t;
```
Here is my patch file if anybody wants to use it to try to fix this
```
diff --git a/src/3rdparty/chromium/third_party/perfetto/include/perfetto/ext/tracing/core/slice.h b/src/3rdparty/chromium/third_party/perfetto/include/perfetto/ext/tracing/core/slice.h
index 4ce66fdeadc..23c2f220c8c 100644
--- a/src/3rdparty/chromium/third_party/perfetto/include/perfetto/ext/tracing/core/slice.h
+++ b/src/3rdparty/chromium/third_party/perfetto/include/perfetto/ext/tracing/core/slice.h
@@ -25,6 +25,7 @@
 #include <vector>
 
 #include "perfetto/base/logging.h"
+#include <cstdint>
 
 namespace perfetto {
 
diff --git a/src/3rdparty/chromium/third_party/perfetto/include/perfetto/ext/tracing/core/trace_packet.h b/src/3rdparty/chromium/third_party/perfetto/include/perfetto/ext/tracing/core/trace_packet.h
index c1e79489e30..320241577e8 100644
--- a/src/3rdparty/chromium/third_party/perfetto/include/perfetto/ext/tracing/core/trace_packet.h
+++ b/src/3rdparty/chromium/third_party/perfetto/include/perfetto/ext/tracing/core/trace_packet.h
@@ -24,6 +24,7 @@
 #include "perfetto/base/export.h"
 #include "perfetto/base/logging.h"
 #include "perfetto/ext/tracing/core/slice.h"
+#include <cstdint>
 
 namespace perfetto {

diff --git a/src/3rdparty/chromium/third_party/perfetto/include/perfetto/tracing/tracing_backend.h b/src/3rdparty/chromium/third_party/perfetto/include/perfetto/tracing/tracing_backend.h
index 67b0d2eb51e..d6f2975af8a 100644
--- a/src/3rdparty/chromium/third_party/perfetto/include/perfetto/tracing/tracing_backend.h
+++ b/src/3rdparty/chromium/third_party/perfetto/include/perfetto/tracing/tracing_backend.h
@@ -21,6 +21,7 @@
 #include <string>

 #include "perfetto/base/export.h"
+#include <cstdint>

 // The embedder can (but doesn't have to) extend the TracingBackend class and
 // pass as an argument to Tracing::Initialize(kCustomBackend) to override the 
diff --git a/src/3rdparty/chromium/third_party/perfetto/src/trace_processor/importers/gzip/gzip_utils.h b/src/3rdparty/chromium/third_party/perfetto/src/trace_processor/importers/gzip/gzip_utils.h
index 624363ff66f..68783e879c8 100644
--- a/src/3rdparty/chromium/third_party/perfetto/src/trace_processor/importers/gzip/gzip_utils.h
+++ b/src/3rdparty/chromium/third_party/perfetto/src/trace_processor/importers/gzip/gzip_utils.h
@@ -18,6 +18,7 @@
 #define SRC_TRACE_PROCESSOR_IMPORTERS_GZIP_GZIP_UTILS_H_
 
 #include <memory>
+#include <cstdint>
 
 struct z_stream_s;
 

```
