From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katago: modernize
Date: Sun, 29 Nov 2026 08:27:54 +0000
Message-ID: <594716.c7253121439@nixpkgs.nixlore.dev>
In-Reply-To: <594716@nixpkgs.nixlore.dev>
References: <594716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594716#issuecomment-7253121439
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 594716`
Commit: `816b10feb9074f50a03b980de42ffd4ac33e9356`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- katagoTensorRT

  ✅ 3 packages built:

- katagoCPU
- katago
- katagoWithCuda

---

katagoTensorRT
<pre> 1132 |     config-&gt;setFlag(BuilderFlag::kPREFER_PRECISION_CONSTRAINTS);
      |                                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/cpp/neuralnet/trtbackend.cpp:1135:86: error: &#x27;kEXPLICIT_BATCH&#x27; is not a member of &#x27;nvinfer1::NetworkDefinitionCreationFlag&#x27;
 1135 |       builder-&gt;createNetworkV2(1U &lt;&lt; static_cast&lt;int&gt;(NetworkDefinitionCreationFlag::kEXPLICIT_BATCH)));
      |                                                                                      ^~~~~~~~~~~~~~~
[ 49%] Building CXX object CMakeFiles/katago.dir/search/asyncbot.cpp.o
[ 50%] Building CXX object CMakeFiles/katago.dir/search/distributiontable.cpp.o
[ 50%] Building CXX object CMakeFiles/katago.dir/search/localpattern.cpp.o
[ 51%] Building CXX object CMakeFiles/katago.dir/search/searchnodetable.cpp.o
[ 52%] Building CXX object CMakeFiles/katago.dir/search/subtreevaluebiastable.cpp.o
[ 53%] Building CXX object CMakeFiles/katago.dir/search/evalcache.cpp.o
make[2]: *** [CMakeFiles/katago.dir/build.make:642: CMakeFiles/katago.dir/neuralnet/trtbackend.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
[ 54%] Building CXX object CMakeFiles/katago.dir/search/patternbonustable.cpp.o
/build/source/cpp/search/searchresults.cpp: In member function &#x27;void Search::getAnalysisData(const SearchNode&amp;, std::vector&lt;AnalysisData&gt;&amp;, int, bool, int, bool) const&#x27;:
/build/source/cpp/search/searchresults.cpp:1059:12: warning: unused variable &#x27;weightSum&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wno-unused-variable-Wunused-variable8;;]
 1059 |     double weightSum = node.stats.weightSum.load(std::memory_order_acquire);
      |            ^~~~~~~~~
make[1]: *** [CMakeFiles/Makefile2:90: CMakeFiles/katago.dir/all] Error 2
make: *** [Makefile:94: all] Error 2</pre>
