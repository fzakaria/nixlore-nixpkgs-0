From: "justinlovinger" <justinlovinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goose-cli, goose-desktop: 1.49.0 -> 1.55.0
Date: Thu, 15 Oct 2026 16:51:54 +0000
Message-ID: <569940.c6197479231@nixpkgs.nixlore.dev>
In-Reply-To: <569940@nixpkgs.nixlore.dev>
References: <569940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569940#issuecomment-6197479231
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Skipped the failing tests, can you try building on other platforms now.
> > > I tried updating to 1.54 but there are even more tests failing, even for x86-64, seems like upstream is pacing pretty hard. I don't have time to get 1.54 working right now, so if this builds lets ship it and someone else can pick up on the new version if they want.
> > 
> > 
> > I wonder if it's worth skipping the check phase entirely, not for this pull request, but for future ones. It seems most of the maintenance burden on this package is bypassing problematic tests. How much practical value does running the tests ourselves bring?
> 
> To be honest it would make our work a lot easier, changes are generally pretty minor to this package. I'm pretty sure goose devs don't require tests passing when they make a release, I saw pretty clear mistakes when trying to build 1.54 which don't relate to our build system. Can other maintainers weigh in on this also, with this change we could get a new version released possibly between goose releases, instead of being many versions behind all the time.

If upstream doesn't require tests to pass, we definitely shouldn't. Otherwise, we're doing work for packaging that should be done upstream, testing the tests. Checking the upstream [release procedure](https://github.com/aaif-goose/goose/blob/main/RELEASE_CHECKLIST.md), running `cargo test --all` is not one of the steps. Instead, they do integration testing by having an LLM run in Goose, use tools, and report problems. That's not something we can do in a sandbox, and it wouldn't be reproducible anyway. Looking at the [prompt for the LLM](https://github.com/aaif-goose/goose/blob/main/goose-self-test.yaml), The LLM _is_ instructed to run some test, but it doesn't appear to run all of them, and given the nature of LLMs, there's no guarantee their release will fail to pass if some tests fails. In conclusion, Goose doesn't use Rust tests the way most projects do, and we shouldn't rely on them to determine whether the package is built correctly.
