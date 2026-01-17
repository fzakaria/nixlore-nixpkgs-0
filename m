From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.raylib-python-cffi.tests: fix the eval
Date: Sat, 17 Jan 2026 18:34:36 +0000
Message-ID: <480960.c3764192603@nixpkgs.nixlore.dev>
In-Reply-To: <480960@nixpkgs.nixlore.dev>
References: <480960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480960#issuecomment-3764192603
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As an FYI, this test could use some cleanup.

For reference, the test was added in https://github.com/NixOS/nixpkgs/pull/387993 and hasn't been touched since.

In addition to the IFD issue mentioned in my last comment, AFAICT the tests don't actually test anything.[^1] All they do is repackage some scripts from `src`, without linting, running them, or doing any other build-time checks.

cc original author @Sigmanificient and reviewer @GaetanLepage 

[^1]: Unless you _run_ the result, which is not how passthru tests are expected to be used; usually a test failure should be a build failure, with no need to run the test's outputs.
