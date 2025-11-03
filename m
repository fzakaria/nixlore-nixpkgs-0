From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shader-slang: 2025.20 -> 2025.21
Date: Mon, 03 Nov 2025 00:33:48 +0000
Message-ID: <457492.c3478574810@nixpkgs.nixlore.dev>
In-Reply-To: <457492@nixpkgs.nixlore.dev>
References: <457492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457492#issuecomment-3478574810
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes that error, though:

```diff
diff --git a/flake.nix b/flake.nix
index 44cc77a..87f94f9 100644
--- a/flake.nix
+++ b/flake.nix
@@ -26,6 +26,7 @@
           }
           ''
             mkdir -p $out/bin
+            export CPLUS_INCLUDE_PATH=${pkgs.unordered_dense}/include/ankerl
             slangc ${helloSlang} -target executable -o $out/bin/hello
           '';
     };
```

And that works for this PR as well.
