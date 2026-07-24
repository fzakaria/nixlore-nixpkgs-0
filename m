From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quickjs: 2025-09-13-2 -> 2026-06-04, unmark as insecure
Date: Fri, 24 Jul 2026 13:35:33 +0000
Message-ID: <545059.r4773650921@nixpkgs.nixlore.dev>
In-Reply-To: <545059@nixpkgs.nixlore.dev>
References: <545059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545059#pullrequestreview-4773650921
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Debugged this with Claude; looks like one of the tests is failing because the out-of-memory error message changed from `"null"` to `"out of memory"`. There's also a failure specific to `aarch64-linux` where apparently the deeper stack from the patch we currently have in Nixpkgs is not deep enough to trigger a stack overflow:

https://github.com/NixOS/nixpkgs/blob/feb59cef2b3421702f9972cf7ea4835a45ecef8b/pkgs/development/python-modules/quickjs/0001-Update-for-QuickJS-2025-04-26-release.patch#L62-L63

Expand this for an `npb` report with a concrete patch.
## [`npb`](https://github.com/samestep/npb/tree/1f26248d0816d3054e26b3ed4ad663a03a0b4a2d) · e07672624f45c81ddf9d6f99a191a9aab291ffb1 → eca990e6dc873f1ab7bcc982a1f03bb2e2f88f17\*

Expand this for a reproducible command.
```sh
npb --base e07672624f45c81ddf9d6f99a191a9aab291ffb1 --head eca990e6dc873f1ab7bcc982a1f03bb2e2f88f17 --patch /dev/stdin -s x86_64-linux -s aarch64-linux -s aarch64-darwin <<'PATCH'
diff --git a/pkgs/development/python-modules/quickjs/0002-Update-for-QuickJS-2026-06-04-release.patch b/pkgs/development/python-modules/quickjs/0002-Update-for-QuickJS-2026-06-04-release.patch
new file mode 100644
index 000000000000..debffabf002d
--- /dev/null
+++ b/pkgs/development/python-modules/quickjs/0002-Update-for-QuickJS-2026-06-04-release.patch
@@ -0,0 +1,20 @@
+--- a/test_quickjs.py
++++ b/test_quickjs.py
+@@ -119,7 +119,7 @@
+         """
+         self.context.eval(code)
+         self.context.set_memory_limit(1000)
+-        with self.assertRaisesRegex(quickjs.JSException, "null"):
++        with self.assertRaisesRegex(quickjs.JSException, "out of memory"):
+             self.context.eval(code)
+         self.context.set_memory_limit(1000000)
+         self.context.eval(code)
+@@ -508,7 +508,7 @@
+         """)
+ 
+         self.assertEqual(f(100), 100)
+-        limit = 1500
++        limit = 3000
+         with self.assertRaises(quickjs.StackOverflow):
+             f(limit)
+         f.set_max_stack_size(2000 * limit)
diff --git a/pkgs/development/python-modules/quickjs/default.nix b/pkgs/development/python-modules/quickjs/default.nix
index 1d5726bee259..0c22061f3e55 100644
--- a/pkgs/development/python-modules/quickjs/default.nix
+++ b/pkgs/development/python-modules/quickjs/default.nix
@@ -24,7 +24,15 @@ buildPythonPackage rec {
     hash = "sha256-nLloXJWOuaK/enZfwXJI94IcsAMYrkBtG4i3gmxuhfw=";
   };
 
-  patches = [ ./0001-Update-for-QuickJS-2025-04-26-release.patch ];
+  patches = [
+    ./0001-Update-for-QuickJS-2025-04-26-release.patch
+    # Refreshes two stale resource-limit test expectations for the newer quickjs
+    # nixpkgs de-vendors in — both limits stay enforced: the out-of-memory
+    # message is now `InternalError: out of memory` (was `null`), and the
+    # stack-overflow guard fires deeper, so the recursion-depth test needs 3000
+    # to overflow (500, then 1500 from 0001, no longer do on aarch64-linux).
+    ./0002-Update-for-QuickJS-2026-06-04-release.patch
+  ];
 
   # Upstream uses Git submodules; let's de-vendor and use Nix, so that we gain security fixes like
   # https://github.com/NixOS/nixpkgs/pull/407469
PATCH
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

➖ → ✅ · 3 packages
- `python313Packages.llm-tools-quickjs.tests.llm-tools-quickjs`
- `python314Packages.llm-tools-quickjs.tests.llm-tools-quickjs`
- `quickjs.tests.version`

⏩ → ✅ · 7 packages
- `python313Packages.llm-tools-quickjs`
- `python313Packages.quickjs`
- `python314Packages.llm-tools-quickjs`
- `python314Packages.quickjs`
- `quickjs`
- `tic-80`
- `wallrizz`

### `aarch64-linux`

➖ → ✅ · 3 packages
- `python313Packages.llm-tools-quickjs.tests.llm-tools-quickjs`
- `python314Packages.llm-tools-quickjs.tests.llm-tools-quickjs`
- `quickjs.tests.version`

⏩ → ✅ · 7 packages
- `python313Packages.llm-tools-quickjs`
- `python313Packages.quickjs`
- `python314Packages.llm-tools-quickjs`
- `python314Packages.quickjs`
- `quickjs`
- `tic-80`
- `wallrizz`

### `aarch64-darwin`

➖ → ✅ · 3 packages
- `python313Packages.llm-tools-quickjs.tests.llm-tools-quickjs`
- `python314Packages.llm-tools-quickjs.tests.llm-tools-quickjs`
- `quickjs.tests.version`

⏩ → ✅ · 7 packages
- `python313Packages.llm-tools-quickjs`
- `python313Packages.quickjs`
- `python314Packages.llm-tools-quickjs`
- `python314Packages.quickjs`
- `quickjs`
- `tic-80`
- `wallrizz`
