From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_21: 21.1.0-rc3 -> 21.1.0
Date: Thu, 28 Aug 2025 13:11:55 +0000
Message-ID: <437137.c3233453356@nixpkgs.nixlore.dev>
In-Reply-To: <437137@nixpkgs.nixlore.dev>
References: <437137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437137#issuecomment-3233453356
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I was just looking at the latest source code of `llvm-ffi`, where I didn't find this `LLVM-21-git` - that's because it was just removed in the last patch release: https://hub.darcs.net/thielema/llvm-ffi/patch/41b95e948c25184e703cafc4b9f337e03056e5d5

master is currently on llvm-ffi 21.0, while `haskell-updates` is on llvm-21.0.0.2, where this should be fixed.

Maybe we can push the eval failure out to when this hits the haskell-updates branch. Something like:
```diff
-    lib.warnIf shouldUpgrade
+    lib.warnIf (shouldUpgrade && super.llvm-ffi.version != "21.0")
```

Then we can handle it later. Alternatively, wait with this PR until haskell-updates is there - but that might take quite a while, due to the stackage major update we're currently doing.
