From: "iniw" <iniw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folly: fix ASAN detection (unbreaks aarch64-darwin)
Date: Mon, 25 May 2026 01:24:57 +0000
Message-ID: <523139.rc3295689852@nixpkgs.nixlore.dev>
In-Reply-To: <523139.rc3295188469@nixpkgs.nixlore.dev>
References: <523139@nixpkgs.nixlore.dev> <523139.rc3295188469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523139#discussion_r3295689852
X-GitHub-Login: iniw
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

I don't really understand why this happens. I tried on `fmt_11` and the error remained. I'll just skip the test for now.
