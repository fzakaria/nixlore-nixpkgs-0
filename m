From: "codifryed" <codifryed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coolercontrol: 4.3.0 -> 4.3.1
Date: Wed, 03 Jun 2026 08:47:42 +0000
Message-ID: <523395.c4610602687@nixpkgs.nixlore.dev>
In-Reply-To: <523395@nixpkgs.nixlore.dev>
References: <523395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523395#issuecomment-4610602687
X-GitHub-Login: codifryed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @OPNA2608,

You're absolutely right of course, and there shouldn't be any build-machine-dependant tests enabled by default.

Some notes:
- This unit test has existed since 4.3.0 and has a leyway of 5ms for build machines, this is clearly not enough, but shouldn't generally be run outside of our dev envs/CI pipelines anyway.
- I have other build systems that take a long time to build the daemon, notably Copr builds for 12 different systems and the daemon build + tests takes 25-30 mins for each to complete (limited compute resources, all in parallel). That's not an excuse, but am a bit surprised, also that no one from the Arch community has mentioned this issue yet.

I will drop this test from the normally run unit test suite (cargo test) in the next release. An option we could do now is to exclude this particular test:
```
checkFlags = [
    # This test has a build-machine dependency and will be removed from the normal test suite in the next release
    "--skip=repositories::hwmon::hwmon_repo::coalescer_tests::fast_device_no_added_latency"
  ];
```
Let me know if you think that would be ok.

This does bring up a point I've been thinking about in any regard: Our tests size is continually increasing and taking more time. These tests are generally all unit tests for internal logic - IMO they don't really apply for building packages, they are more for development and our pipelines. I think I'll start looking into breaking up the test suite to keep things reasonable.
