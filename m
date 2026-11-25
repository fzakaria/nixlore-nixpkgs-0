From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.aotriton: 0.12b -> 0.13b
Date: Wed, 25 Nov 2026 02:37:46 +0000
Message-ID: <584256.c7150971440@nixpkgs.nixlore.dev>
In-Reply-To: <584256@nixpkgs.nixlore.dev>
References: <584256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584256#issuecomment-7150971440
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 584256 --extra-nixpkgs-config '{ rocmSupport = true; }' --skip-package-regex python313*`
Commit: `efbbd3e15fd4835c659ea971d79094468ba35733`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- local-ai
- mistral-inference
- opensplatWithCuda
- tebreak

  :x: 7 packages failed to build:

- crewai
- music-assistant
- obliteratus
- opensplat (opensplatWithRocm)
- vllm
- whisper-ctranslate2
- whisperx

  :white_check_mark: 51 packages built:

- aclpubcheck
- adscan
- aider-chat-full
- aider-chat-with-help
- alpaca
- backgroundremover
- calibre
- cgt-calc
- comfyui
- contact
- convertx
- docling
- docling-serve
- easyocr
- frigate
- headroom
- heretic
- hindsight-api-slim
- hns
- immich-ml
- kirocrew
- lacus
- libretranslate
- maia3
- markitdown
- markitdown-mcp
- meshtastic
- mokuro
- newelle
- open-webui
- openai-whisper
- optiland
- owocr
- pandera
- paperless-ngx
- piper-tts
- pocket-tts
- rembg
- rlama
- rocmPackages.aotriton
- smbcrawler
- tabbyapi
- tests.home-assistant-components.tami4
- tocpdf
- ultralytics
- unbook
- unstructured-api
- vectorcode
- vimPlugins.vectorcode-nvim
- wyoming-faster-whisper
- wyoming-piper

---

Error logs: `x86_64-linux`

crewai
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built crewai-1.15.18-py3-none-any.whl
Finished creating a wheel...
/build/source/lib/crewai/dist /build/source/lib/crewai
Unpacking to: unpacked/crewai-1.15.18...OK
Repacking wheel as ./crewai-1.15.18-py3-none-any.whl...OK
/build/source/lib/crewai
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for crewai-1.15.18-py3-none-any.whl
  - aiosqlite~=0.21.0 not satisfied by version 0.22.1</pre>

obliteratus
<pre>                &quot;print(&#x27;operator UI constructed without a listener&#x27;)&quot;,
            ],
            check=False,
            capture_output=True,
            text=True,
            timeout=120,
        )
        assert probe.returncode == 0, probe.stderr
        assert probe.stdout.strip() == &quot;operator UI constructed without a listener&quot;
&gt;       assert probe.stderr == &quot;&quot;
E       AssertionError: assert &#x27;W20261124 23...s not exist\n&#x27; == &#x27;&#x27;
E
E         + W20261124 23:12:37.011562 140737342650240 agent.cpp:608] sysfs nodes path &#x27;/sys/class/kfd/kfd/topology/nodes&#x27; does not exist

tests/conditional/test_operator_ui.py:33: AssertionError
=========================== short test summary info ============================
FAILED tests/conditional/test_operator_ui.py::test_gradio_application_constructs_without_public_listener - AssertionError: assert &#x27;W20261124 23...s not exist\n&#x27; == &#x27;&#x27;

  + W20261124 23:12:37.011562 140737342650240 agent.cpp:608] sysfs nodes path &#x27;/sys/class/kfd/kfd/topology/nodes&#x27; does not exist
========== 1 failed, 2319 passed, 7 skipped, 14 deselected in 58.99s ===========</pre>

opensplat
<pre>    inlined from &#x27;static std::enable_if_t&lt;((bool)is_same_v&lt;X, T&gt;), decltype (X::forward(nullptr, (declval&lt;Args&gt;)()...))&gt; torch::autograd::Function&lt;T&gt;::apply(Args&amp;&amp; ...) [with X = SphericalHarmonics; Args = {int&amp;, at::Tensor&amp;, at::Tensor&amp;}; T = SphericalHarmonics]&#x27; at /nix/store/1a1wvgs20cm0y2fbhqwcc7vdzb54zgqx-python3.14-torch-2.15.0-dev/include/torch/csrc/autograd/custom_function.h:492:35:
/nix/store/rad3vm43l3zqnyzz9szga2gf0i09f2px-gcc-16.2.0/include/c++/16.2.0/bits/stl_algobase.h:424:32: warning: &#x27;void* __builtin_memmove(void*, const void*, long unsigned int)&#x27; writing between 16 and 9223372036854775800 bytes into a region of size 8 overflows the destination [-Wstringop-overflow=]
  424 |               __builtin_memmove(_GLIBCXX_TO_ADDR(__result),
      |               ~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~
  425 |                                 _GLIBCXX_TO_ADDR(__first),
      |                                 ~~~~~~~~~~~~~~~~~~~~~~~~~~
  426 |                                 __n * sizeof(*__first));
      |                                 ~~~~~~~~~~~~~~~~~~~~~~~
In member function &#x27;constexpr _Tp* std::__new_allocator&lt;_Tp&gt;::allocate(size_type, const void*) [with _Tp = long unsigned int]&#x27;,
    inlined from &#x27;constexpr _Tp* std::allocator&lt; &lt;template-parameter-1-1&gt; &gt;::allocate(std::size_t) [with _Tp = long unsigned int]&#x27; at /nix/store/rad3vm43l3zqnyzz9szga2gf0i09f2px-gcc-16.2.0/include/c++/16.2.0/bits/allocator.h:206:40,
    inlined from &#x27;static constexpr _Tp* std::allocator_traits&lt;std::allocator&lt;_CharT&gt; &gt;::allocate(allocator_type&amp;, size_type) [with _Tp = long unsigned int]&#x27; at /nix/store/rad3vm43l3zqnyzz9szga2gf0i09f2px-gcc-16.2.0/include/c++/16.2.0/bits/alloc_traits.h:638:28,
    inlined from &#x27;constexpr std::_Bvector_base&lt;_Alloc&gt;::_Bit_pointer std::_Bvector_base&lt;_Alloc&gt;::_M_allocate(std::size_t) [with _Alloc = std::allocator&lt;bool&gt;]&#x27; at /nix/store/rad3vm43l3zqnyzz9szga2gf0i09f2px-gcc-16.2.0/include/c++/16.2.0/bits/stl_bvector.h:685:48,
    inlined from &#x27;constexpr void std::vector&lt;bool, _Alloc&gt;::_M_reallocate(size_type) [with _Alloc = std::allocator&lt;bool&gt;]&#x27; at /nix/store/rad3vm43l3zqnyzz9szga2gf0i09f2px-gcc-16.2.0/include/c++/16.2.0/bits/vector.tcc:1187:43,
    inlined from &#x27;constexpr void std::vector&lt;bool, _Alloc&gt;::reserve(size_type) [with _Alloc = std::allocator&lt;bool&gt;]&#x27; at /nix/store/rad3vm43l3zqnyzz9szga2gf0i09f2px-gcc-16.2.0/include/c++/16.2.0/bits/stl_bvector.h:1210:17,
    inlined from &#x27;static std::enable_if_t&lt;((bool)is_same_v&lt;X, T&gt;), decltype (X::forward(nullptr, (declval&lt;Args&gt;)()...))&gt; torch::autograd::Function&lt;T&gt;::apply(Args&amp;&amp; ...) [with X = SphericalHarmonics; Args = {int&amp;, at::Tensor&amp;, at::Tensor&amp;}; T = SphericalHarmonics]&#x27; at /nix/store/1a1wvgs20cm0y2fbhqwcc7vdzb54zgqx-python3.14-torch-2.15.0-dev/include/torch/csrc/autograd/custom_function.h:492:35:
/nix/store/rad3vm43l3zqnyzz9szga2gf0i09f2px-gcc-16.2.0/include/c++/16.2.0/bits/new_allocator.h:162:75: note: destination object of size 8 allocated by &#x27;operator new&#x27;
  162 |           return static_cast&lt;_Tp*&gt;(_GLIBCXX_OPERATOR_NEW(__n * sizeof(_Tp)));
      |                                                                           ^
[20/23] Building CXX object CMakeFiles/opensplat.dir/opensplat.cpp.o
ninja: build stopped: subcommand failed.</pre>
