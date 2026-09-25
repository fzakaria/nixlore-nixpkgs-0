From: "takeda" <takeda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_20: drop
Date: Fri, 25 Sep 2026 17:28:06 +0000
Message-ID: <541445.c5836634051@nixpkgs.nixlore.dev>
In-Reply-To: <541445@nixpkgs.nixlore.dev>
References: <541445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541445#issuecomment-5836634051
X-GitHub-Login: takeda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aduh95 @SuperSandro2000  looks like this MR did not confirm whether github-runner still needs node20 to operate and now the github-runner fails with errors like this one when some builtins (such as `hashFiles()`) are used:

```console
Error: The template is not valid. /run/github-runner/nixos-runner1/[owner]/[repo]/./.github/actions/devenv/action.yml (Line: 40, Col: 14): An error occurred trying to start process '/nix/store/dbayshmzyzmb2fp74fgpdbv5056dbdhb-github-runner-2.337.0/lib/externals/node20/bin/node' with working directory '/run/github-runner/nixos-runner1/[owner]/[repo]'. No such file or directory
```

https://github.com/NixOS/nixpkgs/issues/566909
