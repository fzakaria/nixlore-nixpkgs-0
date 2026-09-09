From: "voidlily" <voidlily@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] actionlint: 1.7.12 -> 1.17.0, change fork due to new maintainer
Date: Wed, 09 Sep 2026 17:54:57 +0000
Message-ID: <561437.c5606361555@nixpkgs.nixlore.dev>
In-Reply-To: <561437@nixpkgs.nixlore.dev>
References: <561437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561437#issuecomment-5606361555
X-GitHub-Login: voidlily
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, figured it out. There were other changes in https://github.com/kjanat/actionlint/pull/151 around fixing the tests with the segfaults I ran into. Building off master with the same checkPhase you did in your upstream flake (looks like it was done that way because the default checkPhase wasn't properly discovering tests, so the package currently isn't running tests on build anyway) got a clean build, so I think in this case the best course of action is to wait for the next release so we have passing tests.

```
  src = fetchFromGitHub {
    owner = "kjanat";
    repo = "actionlint";
    rev = "707c6566a978a3da27ac8b1abc6172a58d5e006d";
    hash = "sha256-UkzKBWmaLwvC30nAX0fu8tZ7aoD1iAxsHs2E2WzytM8=";
  };
```
