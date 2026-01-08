From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: dcgm
Date: Thu, 08 Jan 2026 14:22:08 +0000
Message-ID: <478083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478083
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce
```
nix-build --expr '
      let
        pkgs = import /home/jrestivo/dev/nixpkgs {
          config = {
            allowUnfree = true;
          };
        };
      in
      pkgs.dcgm
    '
```
on commit b8aae46b543254257f1221efa3f47dd5f5508d4a

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output
```console
/nix/store/fd66nwdzxhjgwragi60kw9rhyygc9pwy-boost-1.86.0-dev/include/boost/process/extend.hpp:8:1: note: '#pragma message: This header is deprecated. Use <boost/process/v1/extend.hpp> instead.'
    8 | BOOST_HEADER_DEPRECATED("<boost/process/v1/extend.hpp>")
      | ^~~~~~~~~~~~~~~~~~~~~~~
ninja: build stopped: subcommand failed.
error: Cannot build '/nix/store/7rnb1gayq67gkwvsmpyx4k8ab43dqz4a-dcgm-4.3.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/jb8zqswakh4940dr4614hycg13h9781h-dcgm-4.3.1
       Last 25 log lines:
       > [29/558] Building CXX object CMakeFiles/childprocess.dir/common/ChildProcess/FramedChannel.cpp.o
       > [30/558] Building CXX object CMakeFiles/dcgm_common.dir/common/LsHw.cpp.o
       > [31/558] Building CXX object CMakeFiles/dcgm_common.dir/common/FingerprintStore.cpp.o
       > [32/558] Building CXX object CMakeFiles/dcgm_common.dir/common/CpuHelpers.cpp.o
       > [33/558] Building CXX object CMakeFiles/dcgm_common.dir/common/DcgmStatCollection.cpp.o
       > [34/558] Building CXX object CMakeFiles/dcgm_common.dir/common/DcgmUtilities.cpp.o
       > [35/558] Building CXX object CMakeFiles/dcgm_common.dir/common/DcgmChildProcessManager.cpp.o
       > [36/558] Building CXX object CMakeFiles/transport_objects.dir/common/transport/DcgmIpc.cpp.o
       > [37/558] Building CXX object CMakeFiles/childprocess.dir/common/ChildProcess/ChildProcess.cpp.o
       > In file included from /nix/store/fd66nwdzxhjgwragi60kw9rhyygc9pwy-boost-1.86.0-dev/include/boost/smart_ptr/detail/requires_cxx11.hpp:9,
       >                  from /nix/store/fd66nwdzxhjgwragi60kw9rhyygc9pwy-boost-1.86.0-dev/include/boost/smart_ptr/shared_ptr.hpp:17,
       >                  from /nix/store/fd66nwdzxhjgwragi60kw9rhyygc9pwy-boost-1.86.0-dev/include/boost/shared_ptr.hpp:17,
       >                  from /nix/store/fd66nwdzxhjgwragi60kw9rhyygc9pwy-boost-1.86.0-dev/include/boost/date_time/time_clock.hpp:17,
       >                  from /nix/store/fd66nwdzxhjgwragi60kw9rhyygc9pwy-boost-1.86.0-dev/include/boost/date_time/posix_time/posix_time_types.hpp:10,
       >                  from /nix/store/fd66nwdzxhjgwragi60kw9rhyygc9pwy-boost-1.86.0-dev/include/boost/asio/time_traits.hpp:23,
       >                  from /nix/store/fd66nwdzxhjgwragi60kw9rhyygc9pwy-boost-1.86.0-dev/include/boost/asio/detail/timer_queue_ptime.hpp:22,
       >                  from /nix/store/fd66nwdzxhjgwragi60kw9rhyygc9pwy-boost-1.86.0-dev/include/boost/asio/detail/deadline_timer_service.hpp:31,
       >                  from /nix/store/fd66nwdzxhjgwragi60kw9rhyygc9pwy-boost-1.86.0-dev/include/boost/asio/basic_deadline_timer.hpp:25,
       >                  from /nix/store/fd66nwdzxhjgwragi60kw9rhyygc9pwy-boost-1.86.0-dev/include/boost/asio.hpp:33,
       >                  from /build/source/common/ChildProcess/Pipe.hpp:17,
       >                  from /build/source/common/ChildProcess/ChildProcess.cpp:28:
       > /nix/store/fd66nwdzxhjgwragi60kw9rhyygc9pwy-boost-1.86.0-dev/include/boost/process/extend.hpp:8:1: note: '#pragma message: This header is deprecated. Use <boost/process/v1/extend.hpp> instead.'
       >     8 | BOOST_HEADER_DEPRECATED("<boost/process/v1/extend.hpp>")
       >       | ^~~~~~~~~~~~~~~~~~~~~~~
       > ninja: build stopped: subcommand failed.
       For full logs, run:
         nix log /nix/store/7rnb1gayq67gkwvsmpyx4k8ab43dqz4a-dcgm-4.3.1.drv
```
### Additional context

Actually fails on master. Didn't try on unstable. Likely related to #475479 because this was building a month or two ago.

This patch fixed the build for me:
```
diff --git a/common/DcgmStringHelpers.cpp b/common/DcgmStringHelpers.cpp
--- a/common/DcgmStringHelpers.cpp
+++ b/common/DcgmStringHelpers.cpp
@@ -14,6 +14,7 @@
  * limitations under the License.
  */
 #include "DcgmStringHelpers.h"
+#include <algorithm>

 #include <cstring>
 #include <set>
diff --git a/common/EntityListHelpers.cpp b/common/EntityListHelpers.cpp
--- a/common/EntityListHelpers.cpp
+++ b/common/EntityListHelpers.cpp
@@ -108,7 +108,7 @@ EntityMapTypedIterator() = default;

     bool operator==(EntityMapTypedIterator const &other) const
     {
-        return m_it == other.it;
+        return m_it == other.m_it;
     }

     template <typename Y>
diff --git a/nvvs/include/IgnoreErrorCodesHelper.h b/nvvs/include/IgnoreErrorCodesHelper.h
--- a/nvvs/include/IgnoreErrorCodesHelper.h
+++ b/nvvs/include/IgnoreErrorCodesHelper.h
@@ -22,6 +22,7 @@
 #include <exception>
 #include <map>
+#include <optional>
 #include <string>
 #include <unordered_set>
```
But, I haven't tested it at runtime yet. And, I'm not even sure it's worth upstreaming because we have an update in progress with #474721 .

### System metadata

system: "x86_64-linux", multi-user?: no, version: nix-env (Nix) 2.33.0, nixpkgs: not found

### Notify maintainers

I'm not sure how to tag a team...

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/478083
