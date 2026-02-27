From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsCross.wasi32.buildPackages.rustc: fix build
Date: Fri, 27 Feb 2026 15:03:54 +0000
Message-ID: <463720.c3973422584@nixpkgs.nixlore.dev>
In-Reply-To: <463720@nixpkgs.nixlore.dev>
References: <463720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463720#issuecomment-3973422584
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those hacks should be documented at least

And fixing the `--target wasm32-wasip1` line is a one-line patch, the other two are complicated (I think the linker has to be set in rustc compilation flags, but I couldn't figure out which flag and what value)

```diff
diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index d05c05910523..5e428303a54a 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -415,6 +415,7 @@ rec {
 
   wasi32 = {
     config = "wasm32-unknown-wasi";
+    rust.rustcTarget = "wasm32-wasip1";
     useLLVM = true;
   };
 
```
