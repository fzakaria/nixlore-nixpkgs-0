From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustfs: reduce test compilation resource usage
Date: Sat, 05 Sep 2026 23:09:50 +0000
Message-ID: <560081.c5555415784@nixpkgs.nixlore.dev>
In-Reply-To: <560081@nixpkgs.nixlore.dev>
References: <560081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560081#issuecomment-5555415784
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am currently trying to update it to rc.5 and it wasn't even compiling for my anymore because of excessive ram usage. (I even was working on rc.4 but before I found a solution rc.5 was released.)


My workaround is:

```diff
+  # Upstream's release profile uses thin LTO with a single codegen unit, which
+  # makes rustc get OOM-killed while compiling the test targets.
+  preCheck = ''
+    export CARGO_PROFILE_RELEASE_LTO=false
+    export CARGO_PROFILE_RELEASE_CODEGEN_UNITS=16
+  '';
```

but I currently dont have any comparisons for the build time.
I would love to keep the normal build and test build as similar as possible.
