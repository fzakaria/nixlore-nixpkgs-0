From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] meta.problems: Custom package problems [RFC127]
Date: Sat, 31 Jan 2026 15:33:50 +0000
Message-ID: <478539.c3828720693@nixpkgs.nixlore.dev>
In-Reply-To: <478539@nixpkgs.nixlore.dev>
References: <478539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478539#issuecomment-3828720693
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ConnorBaker Thanks for the detailed explanation! I've created another draft PR based on the one here to implement a `broken` error kind: https://github.com/tweag/nixpkgs/pull/111

With that, it should be possible for you to do this for assertions:

```nix
meta.problems = optionalAttrs (! assertion) { 
  libBeforeStatic.message = "lib output precedes static output"
} // optionalAttrs (! anotherAssertion) {
  # ...
};
```

We could also consider adding a generic `enable`/`condition`/`assertion` field to problems to make this more ergonomic.

If an assertion is wrong, it causes evaluation to fail with the message displayed, along with info on how specific assertions can be switched to just warn or be entirely ignored.

I believe this would be appropriate for both the current `brokenAssertions` and `platformAssertions`, while not setting any `meta.broken` and `meta.badPlatforms` values. I plan to make a PR switching all of them for you to test, but early feedback is also appreciated :)
