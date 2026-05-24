From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folly: fix ASAN detection (unbreaks aarch64-darwin)
Date: Sun, 24 May 2026 19:29:20 +0000
Message-ID: <523139.rc3295188469@nixpkgs.nixlore.dev>
In-Reply-To: <523139.r4353300216@nixpkgs.nixlore.dev>
References: <523139@nixpkgs.nixlore.dev> <523139.r4353300216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523139#discussion_r3295188469
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/folly/fmt-trailing-dot-zero.patch b/pkgs/by-name/fo/folly/fmt-trailing-dot-zero.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/folly/json/test/JsonTest.cpp
> ++++ b/folly/json/test/JsonTest.cpp
> +@@ -1442,7 +1442,7 @@ TEST(Json, FloatFormatField) {
> +   EXPECT_EQ(R"({"a":1.5,"b":1})", folly::json::serialize(v, opts));
> + 
> +   opts.float_format = FloatFormat::SHORTEST_TRAILING_DOT_ZERO;
> +-  EXPECT_EQ(R"({"a":1.5,"b":1.0})", folly::json::serialize(v, opts));
> ++  EXPECT_EQ(R"({"a":1.5,"b":1.})", folly::json::serialize(v, opts));

This seems like a bug, given `FloatFormat::SHORTEST_TRAILING_DOT_ZERO`?

We can switch the `fmt` version if upstream expects it and it’s one we have in‐tree.

In the worst case, I’d rather skip the test if necessary than patch it for an incorrect result.
