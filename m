From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osu-lazer: remove OSU_DISABLE_ERROR_REPORTING
Date: Thu, 28 May 2026 14:24:07 +0000
Message-ID: <525168.c4565016423@nixpkgs.nixlore.dev>
In-Reply-To: <525168@nixpkgs.nixlore.dev>
References: <525168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525168#issuecomment-4565016423
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just to check my understanding, `OSU_DISABLE_ERROR_REPORTING` is error-ing after ppy changed the DSN to localhost?

> We fixed it by adding OSU_ERROR_REPORTING=0 variable.

is this a typo? `OSU_ERROR_REPORTING` isn't in the code base

> However after https://github.com/ppy/osu/commit/c74c54d7706ae823d2ca33203ba1eee15a1002b5 it works without the environment variable set.

and that commit changed the DSN to a empty string and error reporting code path will not trigger even if `OSU_DISABLE_ERROR_REPORTING` is set?

my understanding is that, since in `osu.Game/Utils/SentryLogger.cs`, the code path for `OSU_DISABLE_ERROR_REPORTING` still exist, the game should still work no matter what the DSN changes to, and there's non-zero chance they would re-enable the "official" DSN after a while... (i.e. I'm in favor of keep `OSU_DISABLE_ERROR_REPORTING` until we can confirm the official DSN will only appear in official binary release)
