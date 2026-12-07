From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.aotriton: 0.12b -> 0.13b
Date: Mon, 07 Dec 2026 01:36:45 +0000
Message-ID: <584256.c7469033448@nixpkgs.nixlore.dev>
In-Reply-To: <584256@nixpkgs.nixlore.dev>
References: <584256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584256#issuecomment-7469033448
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm under the impression ninja prints a nothing unless there's a failure by default. Building locally the log around where the build stops looks like this: 

```
...
-- Build files have been written to: /build/aotriton/build
cmake: enabled parallel building
cmake: enabled parallel installing
configurePhase completed in 5 minutes 7 seconds
Running phase: installPhase
[0/2] Re-checking globbed directories...
^N[246047/246049] Install the project...
-- Install configuration: "RelWithDebInfo"
-- Install configuration: "RelWithDebInfo"
-- Installing: /nix/store/q7sw5syf24m5lrrm8dafyfbkpgfld7w4-aotriton-0.13b/include/aotriton/config.h
-- Up-to-date: /nix/store/q7sw5syf24m5lrrm8dafyfbkpgfld7w4-aotriton-0.13b/include/aotriton
-- Installing: /nix/store/q7sw5syf24m5lrrm8dafyfbkpgfld7w4-aotriton-0.13b/include/aotriton/dtypes.h
-- Installing: /nix/store/q7sw5syf24m5lrrm8dafyfbkpgfld7w4-aotriton-0.13b/include/aotriton/runtime.h
-- Installing: /nix/store/q7sw5syf24m5lrrm8dafyfbkpgfld7w4-aotriton-0.13b/include/aotriton/flash.h
-- Installing: /nix/store/q7sw5syf24m5lrrm8dafyfbkpgfld7w4-aotriton-0.13b/include/aotriton/util.h
-- Installing: /nix/store/q7sw5syf24m5lrrm8dafyfbkpgfld7w4-aotriton-0.13b/include/aotriton/cpp_tune.h
-- Installing: /nix/store/q7sw5syf24m5lrrm8dafyfbkpgfld7w4-aotriton-0.13b/include/aotriton/_internal
...
```

That's running the hydra reproduction script with `--check`.

If it's a weird interaction where hydra's terminal? is receiving 200k copies of `\r` we can do something like this:

```diff
-    ninja install -j$NIX_BUILD_CORES
+    trap 'echo "--- Build failed: last 50 lines ---"; tail -n 50 tmp_ninja.log;' ERR
+
+    NINJA_STATUS="PROGRESS [%f/%t]" ninja -v -j$NIX_BUILD_CORES  \
+      | tee "tmp_ninja.log" \
+      | awk '/^PROGRESS \[[0-9]*000\// || !/^PROGRESS/'
+
+    echo "--- Build succeeded: final lines ---"
+    tail -n 20 tmp_ninja.log
+    trap - ERR
+    [[ -f tmp_ninja.log ]] && rm tmp_ninja.log
```
