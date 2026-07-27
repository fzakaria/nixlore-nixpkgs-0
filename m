From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github: Bump actions/checkout from 6.0.3 to 7.0.1
Date: Mon, 27 Jul 2026 20:16:48 +0000
Message-ID: <545205.c5096343042@nixpkgs.nixlore.dev>
In-Reply-To: <545205@nixpkgs.nixlore.dev>
References: <545205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545205#issuecomment-5096343042
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke at least the backport workflow, for example https://github.com/NixOS/nixpkgs/actions/runs/30301661512/job/90095811362.

Failure is:

```
Refusing to check out fork pull request code from a 'pull_request_target' workflow. This workflow runs with the base repository's GITHUB_TOKEN, secrets, default-branch cache scope, and runner access. Fetching and executing a fork's code in that trusted context commonly leads to "pwn request" vulnerabilities. To opt in, review the risks at https://gh.io/securely-using-pull_request_target and set 'allow-unsafe-pr-checkout: true' on the actions/checkout step.
```

It's related to that breaking change in v7.
