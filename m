From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] at-spi2-core: fix systemdLibs dependency
Date: Sun, 17 Aug 2025 15:08:45 +0000
Message-ID: <433749.c3194446608@nixpkgs.nixlore.dev>
In-Reply-To: <433749@nixpkgs.nixlore.dev>
References: <433749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433749#issuecomment-3194446608
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is a different one: We have two triggers to run the PR workflow on `pull_request_target` (regular PRs) and `pull_request` (when testing changes to CI itself). You can see that all the `pull_request_target` jobs pass just fine. The `pull_request` trigger was only run for a few secs while changing the branch, because at that time GHA thought there were changes to the `.github` folder. Since these changes are not there anymore after both the target branch was changed and the rebase done, this trigger is not running anymore - and thus the cancelled job remains as "failed" and is not updated.

It's on my radar already, but fixing this takes a bit more work.

In such a case, you can double check whether `PR / no PR failures (pull_request_target)` is skipped. If it is skipped, that means the PR is good (for GHA). You can ignore `PR / no PR failures (pull_request)` in this case.
