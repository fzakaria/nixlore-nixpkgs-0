From: "Liam-DeVoe" <Liam-DeVoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hypothesis-jsonschema: init at 0.23.1
Date: Tue, 17 Feb 2026 13:12:36 +0000
Message-ID: <478136.c3914638385@nixpkgs.nixlore.dev>
In-Reply-To: <478136@nixpkgs.nixlore.dev>
References: <478136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478136#issuecomment-3914638385
X-GitHub-Login: Liam-DeVoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The derivation seems to fail due to pytest failure.

I think this is because we switched from installing from github to installing from pypi. In the former case, we install the full package, including all the tests, json files, changelog.md, etc. In the latter case, we install from the sdist, which does not include the full set of files necessary to run the tests. (It is not typical for python packages to include tests in their sdists.)

Should I switch back to github?
