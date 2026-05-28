From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osu-lazer: remove OSU_DISABLE_ERROR_REPORTING
Date: Thu, 28 May 2026 16:08:25 +0000
Message-ID: <525168.c4565999525@nixpkgs.nixlore.dev>
In-Reply-To: <525168@nixpkgs.nixlore.dev>
References: <525168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525168#issuecomment-4565999525
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> just to check my understanding, OSU_DISABLE_ERROR_REPORTING is error-ing after ppy changed the DSN to localhost?

The error happened after ppy changed the DSN to localhost, and to fix the error we added that environment variable. After it was changed from localhost to an empty string, the environment variable seems redundant.

> > We fixed it by adding OSU_ERROR_REPORTING=0 variable.

> is this a typo? OSU_ERROR_REPORTING isn't in the code base

Yes, it was a typo. I meant `OSU_DISABLE_ERROR_REPORTING`.

> and that commit changed the DSN to a empty string and error reporting code path will not trigger even if OSU_DISABLE_ERROR_REPORTING is set?

Exactly :)

> my understanding is that, since in osu.Game/Utils/SentryLogger.cs, the code path for OSU_DISABLE_ERROR_REPORTING still exist, the game should still work no matter what the DSN changes to, and there's non-zero chance they would re-enable the "official" DSN after a while... (i.e. I'm in favor of keep OSU_DISABLE_ERROR_REPORTING until we can confirm the official DSN will only appear in official binary release)

I assumed that the DSN won't be changed from an empty string in the source code, but if it will be changed again (to localhost or something invalid), this PR could break things. In that case we should notice it during a package update and add this back or make other changes.
I'm happy to keep this variable live for now and come back or close this later.

Also now I did a bit of research to confirm that an empty string basically disabled Sentry (source: https://docs.sentry.io/concepts/key-terms/dsn-explainer/). Overall currently this PR is a cleanup assuming ppy doesn't change DSN.
