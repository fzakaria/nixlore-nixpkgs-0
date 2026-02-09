From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] DRAFT Darwin test - DO NOT MERGE
Date: Mon, 09 Feb 2026 23:10:30 +0000
Message-ID: <488843.c3874360092@nixpkgs.nixlore.dev>
In-Reply-To: <488843@nixpkgs.nixlore.dev>
References: <488843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488843#issuecomment-3874360092
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 488843`
Commit: [`34c199307b4333e613049070dadc8cb72d8a7bf6`](https://github.com/NixOS/nixpkgs/commit/34c199307b4333e613049070dadc8cb72d8a7bf6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/34c199307b4333e613049070dadc8cb72d8a7bf6..pull/488843/head))
Merge: [`e0782984e875308f02528b6ddf250eb7642d2ef5`](https://github.com/NixOS/nixpkgs/commit/e0782984e875308f02528b6ddf250eb7642d2ef5)

Logs: https://github.com/returntoreality/nixpkgs-review-gha/actions/runs/21842628804

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 7 packages built:

- indi-3rdparty.indi-asi
- indi-3rdparty.indi-astroasis
- indi-3rdparty.indi-qhy
- indi-3rdparty.indi-svbony
- indi-full
- indi-with-drivers
- indilib

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- indi-3rdparty.indi-asi
- indi-3rdparty.indi-astroasis
- indi-3rdparty.indi-qhy
- indi-3rdparty.indi-svbony

  :white_check_mark: 3 packages built:

- indi-full
- indi-with-drivers
- indilib

---

Error logs: `aarch64-darwin`

indi-3rdparty.indi-asi
<pre>      ASIBase::UpdateCCDFrame(int, int, int, int) in asi_base.cpp.o
  &quot;_ASIStartExposure&quot;, referenced from:
      ASIBase::workerBlinkExposure(std::__1::atomic&lt;bool&gt; const&amp;, int, float) in asi_base.cpp.o
      ASIBase::workerExposure(std::__1::atomic&lt;bool&gt; const&amp;, float) in asi_base.cpp.o
  &quot;_ASIStartVideoCapture&quot;, referenced from:
      ASIBase::workerStreamVideo(std::__1::atomic&lt;bool&gt; const&amp;) in asi_base.cpp.o
  &quot;_ASIStopExposure&quot;, referenced from:
      ASIBase::workerExposure(std::__1::atomic&lt;bool&gt; const&amp;, float) in asi_base.cpp.o
      ASIBase::Disconnect() in asi_base.cpp.o
      ASIBase::AbortExposure() in asi_base.cpp.o
  &quot;_ASIStopVideoCapture&quot;, referenced from:
      ASIBase::workerStreamVideo(std::__1::atomic&lt;bool&gt; const&amp;) in asi_base.cpp.o
      ASIBase::setupParams() in asi_base.cpp.o
      ASIBase::Disconnect() in asi_base.cpp.o
      ASIBase::StopStreaming() in asi_base.cpp.o
ld: symbol(s) not found for architecture arm64
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
[15/23] Building CXX object CMakeFiles/asi_camera_test.dir/asi_camera_test.cpp.o
[16/23] Building CXX object CMakeFiles/asi_multi_camera_test.dir/asi_multi_camera_test.cpp.o
ninja: build stopped: subcommand failed.</pre>

indi-3rdparty.indi-astroasis
<pre>/nix/store/7rapv23j5cqcpjmgw6nyl9pjh2m6s0r4-indilib-2.1.8/include/libindi/indipropertyview.h:842:20: note: explicitly cast the pointer to silence this warning
  842 |             memset(this, 0, sizeof(*this));
      |                    ^
      |                    (void*)
/nix/store/7rapv23j5cqcpjmgw6nyl9pjh2m6s0r4-indilib-2.1.8/include/libindi/indipropertyview.h:952:20: warning: first argument in call to &#x27;memset&#x27; is a pointer to non-trivially copyable type &#x27;INDI::WidgetView&lt;IBLOB&gt;&#x27; [-Wnontrivial-memcall]
  952 |             memset(this, 0, sizeof(*this));
      |                    ^
/nix/store/7rapv23j5cqcpjmgw6nyl9pjh2m6s0r4-indilib-2.1.8/include/libindi/indipropertyview.h:952:20: note: explicitly cast the pointer to silence this warning
  952 |             memset(this, 0, sizeof(*this));
      |                    ^
      |                    (void*)
/nix/store/7rapv23j5cqcpjmgw6nyl9pjh2m6s0r4-indilib-2.1.8/include/libindi/indipropertyview.h:971:44: warning: first argument in call to &#x27;memset&#x27; is a pointer to non-trivially copyable type &#x27;INDI::WidgetView&lt;IBLOB&gt;&#x27; [-Wnontrivial-memcall]
  971 |             /* free(this-&gt;blob); */ memset(this, 0, sizeof(*this));
      |                                            ^
/nix/store/7rapv23j5cqcpjmgw6nyl9pjh2m6s0r4-indilib-2.1.8/include/libindi/indipropertyview.h:971:44: note: explicitly cast the pointer to silence this warning
  971 |             /* free(this-&gt;blob); */ memset(this, 0, sizeof(*this));
      |                                            ^
      |                                            (void*)
10 warnings generated.
ninja: build stopped: subcommand failed.</pre>

indi-3rdparty.indi-qhy
<pre>      |                    ^
      |                    (void*)
/nix/store/7rapv23j5cqcpjmgw6nyl9pjh2m6s0r4-indilib-2.1.8/include/libindi/indipropertyview.h:971:44: warning: first argument in call to &#x27;memset&#x27; is a pointer to non-trivially copyable type &#x27;INDI::WidgetView&lt;IBLOB&gt;&#x27; [-Wnontrivial-memcall]
  971 |             /* free(this-&gt;blob); */ memset(this, 0, sizeof(*this));
      |                                            ^
/nix/store/7rapv23j5cqcpjmgw6nyl9pjh2m6s0r4-indilib-2.1.8/include/libindi/indipropertyview.h:971:44: note: explicitly cast the pointer to silence this warning
  971 |             /* free(this-&gt;blob); */ memset(this, 0, sizeof(*this));
      |                                            ^
      |                                            (void*)
In file included from /nix/build/nix-3903-2850243462/source/indi-qhy/qhy_focuser.cpp:36:
/nix/store/7rapv23j5cqcpjmgw6nyl9pjh2m6s0r4-indilib-2.1.8/include/libindi/indijson.hpp:23677:35: warning: identifier &#x27;_json&#x27; preceded by whitespace in a literal operator declaration is deprecated [-Wdeprecated-literal-operator]
 23677 | inline nlohmann::json operator &quot;&quot; _json(const char* s, std::size_t n)
       |                       ~~~~~~~~~~~~^~~~~
       |                       operator&quot;&quot;_json
/nix/store/7rapv23j5cqcpjmgw6nyl9pjh2m6s0r4-indilib-2.1.8/include/libindi/indijson.hpp:23685:49: warning: identifier &#x27;_json_pointer&#x27; preceded by whitespace in a literal operator declaration is deprecated [-Wdeprecated-literal-operator]
 23685 | inline nlohmann::json::json_pointer operator &quot;&quot; _json_pointer(const char* s, std::size_t n)
       |                                     ~~~~~~~~~~~~^~~~~~~~~~~~~
       |                                     operator&quot;&quot;_json_pointer
12 warnings generated.
ninja: build stopped: subcommand failed.</pre>

indi-3rdparty.indi-svbony
<pre>      SVBONYBase::activateCooler(bool) in svbony_base.cpp.o
      SVBONYBase::ISNewNumber(char const*, char const*, double*, char**, int) in svbony_base.cpp.o
      SVBONYBase::ISNewSwitch(char const*, char const*, ISState*, char**, int) in svbony_base.cpp.o
      SVBONYBase::SetTemperature(double) in svbony_base.cpp.o
      ...
  &quot;_SVBSetOutputImageType&quot;, referenced from:
      SVBONYBase::UpdateCCDFrame(int, int, int, int) in svbony_base.cpp.o
  &quot;_SVBSetROIFormat&quot;, referenced from:
      SVBONYBase::SetROIFormat(int, int, int, int, int) in svbony_base.cpp.o
  &quot;_SVBStartVideoCapture&quot;, referenced from:
      SVBONYBase::workerStreamVideo(std::__1::atomic&lt;bool&gt; const&amp;) in svbony_base.cpp.o
      SVBONYBase::workerExposure(std::__1::atomic&lt;bool&gt; const&amp;, float) in svbony_base.cpp.o
  &quot;_SVBStopVideoCapture&quot;, referenced from:
      SVBONYBase::workerStreamVideo(std::__1::atomic&lt;bool&gt; const&amp;) in svbony_base.cpp.o
      SVBONYBase::setupParams() in svbony_base.cpp.o
      SVBONYBase::Disconnect() in svbony_base.cpp.o
      SVBONYBase::AbortExposure() in svbony_base.cpp.o
ld: symbol(s) not found for architecture arm64
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
ninja: build stopped: subcommand failed.</pre>
