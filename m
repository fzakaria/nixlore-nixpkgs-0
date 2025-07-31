From: "Jonathan del Strother" <me@delstrother.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remove-references-to: Fix sanitizing headers when filenames have spaces in
Date: Thu, 31 Jul 2025 15:52:14 +0000
Message-ID: <429882.patch.00494ea7d212@nixpkgs.nixlore.dev>
In-Reply-To: <429882@nixpkgs.nixlore.dev>
References: <429882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429882/commits/00494ea7d212fa3b5b1c349f327d8f175a8077d4
X-GitHub-Login: jdelStrother
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sanitiseHeaderPathsHook uses remove-references-to, where `eval "$hook" "$region"` is trying to call `signIfRequired` with a file path. However, `eval "signIfRequired" "foo bar"` actually calls signIfRequired with two arguments "foo" and "bar".

This was causing boost builds to fail on darwin with:

```
sanitiseHeaderPaths: sanitising header path in /nix/store/cisfk7wp3llzicrrxdg031c7y6dl8qfs-boost-1.82.0-dev/include/boost/serialization/collection_size_type copy.hpp
libc++abi: terminating due to uncaught exception of type std::runtime_error: opening input file: No such file or directory
/nix/store/w3q1nvfb44cmc0a3pdky0654ll7nca7n-signing-utils: line 24: 64192 Abort trap: 6           /nix/store/dqrpsqnanf3cr9nalcnl7pvbdwrqrwfk-sigtool-0.1.3/bin/sigtool --file "$file" check-requires-signature
Unexpected exit status from sigtool: 134
```

Or, with extra debugging:

```
+ eval signIfRequired '/nix/store/053hs64698lvs5wf5m0ydcqjpnip8vqg-boost-1.77.0-dev/include/boost/serialization/collection_size_type copy.hpp'
++ signIfRequired /nix/store/053hs64698lvs5wf5m0ydcqjpnip8vqg-boost-1.77.0-dev/include/boost/serialization/collection_size_type copy.hpp
++ local file=/nix/store/053hs64698lvs5wf5m0ydcqjpnip8vqg-boost-1.77.0-dev/include/boost/serialization/collection_size_type
++ checkRequiresSignature /nix/store/053hs64698lvs5wf5m0ydcqjpnip8vqg-boost-1.77.0-dev/include/boost/serialization/collection_size_type
++ local file=/nix/store/053hs64698lvs5wf5m0ydcqjpnip8vqg-boost-1.77.0-dev/include/boost/serialization/collection_size_type
++ local rc=0
++ /nix/store/lqhw9siq8a9xa3yp79cn17i56ngx5y5l-sigtool-0.1.3/bin/sigtool --file /nix/store/053hs64698lvs5wf5m0ydcqjpnip8vqg-boost-1.77.0-dev/include/boost/serialization/collection_size_type check-requires-signature
libc++abi: terminating due to uncaught exception of type std::runtime_error: opening input file: No such file or directory
/nix/store/qa2phyrw78sg8axqcqrh0mqi04bqpk9i-signing-utils: line 24: 88164 Abort trap: 6           /nix/store/lqhw9siq8a9xa3yp79cn17i56ngx5y5l-sigtool-0.1.3/bin/sigtool --file "$file" check-requires-signature
++ rc=134
++ '[' 134 -eq 0 ']'
++ '[' 134 -eq 1 ']'
++ echo 'Unexpected exit status from sigtool: 134'
```

I don't think eval is actually necessary here, remove it.
---
 pkgs/build-support/nuke-references/nuke-refs.sh                 | 2 +-
 pkgs/build-support/remove-references-to/remove-references-to.sh | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/nuke-references/nuke-refs.sh b/pkgs/build-support/nuke-references/nuke-refs.sh
index 21eb855cbad9..92fb09ffe1d3 100644
--- a/pkgs/build-support/nuke-references/nuke-refs.sh
+++ b/pkgs/build-support/nuke-references/nuke-refs.sh
@@ -27,7 +27,7 @@ for i in "$@"; do
         mv "$i.tmp" "$i"
 
         for hook in "${fixupHooks[@]}"; do
-            eval "$hook" "$i"
+            "$hook" "$i"
         done
     fi
 done
diff --git a/pkgs/build-support/remove-references-to/remove-references-to.sh b/pkgs/build-support/remove-references-to/remove-references-to.sh
index a4d068eb591e..5ea3c53b6c09 100755
--- a/pkgs/build-support/remove-references-to/remove-references-to.sh
+++ b/pkgs/build-support/remove-references-to/remove-references-to.sh
@@ -32,6 +32,6 @@ done
 
 for region in "${regions[@]}"; do
     for hook in "${fixupHooks[@]}"; do
-        eval "$hook" "$region"
+        "$hook" "$region"
     done
 done
