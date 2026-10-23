From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperless-ngx: 3.3.3 -> 3.3.4
Date: Fri, 23 Oct 2026 02:18:46 +0000
Message-ID: <577573.c6355812113@nixpkgs.nixlore.dev>
In-Reply-To: <577573@nixpkgs.nixlore.dev>
References: <577573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577573#issuecomment-6355812113
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of `nixpkgs-review pr 577573 --tests`, it would build one of the dependencies, `wandb`. The `test_run_git_unusable_executable_raises_command_error` test initially failed and paperless failed to build.

```
# AssertionError: Regex pattern did not match.
#  Expected regex: 'failed to run'
#  Actual message: 'git --version exited with 127: '
```

I considered ignoring that test as part of this change request, but caused number of rebuilds to skyrocket. Ultimately backed out that change. Subsequent run of `nixpkgs-review` shows no issues.
