From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Allow meta.problems while preventing internal use of certain kinds
Date: Wed, 24 Jun 2026 06:04:31 +0000
Message-ID: <533376.c4786359286@nixpkgs.nixlore.dev>
In-Reply-To: <533376@nixpkgs.nixlore.dev>
References: <533376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533376#issuecomment-4786359286
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my testing, CI still seems to throw. Adding `meta.problems.removal.message = "some message";` to cubocore, I got:
```
Evaluation failed with exit code 1
error: builder for '/nix/store/f0z39zp9rdgva26ma7si8lq4kpav7ci5-nixpkgs-eval-x86_64-linux.drv' failed with exit code 15;
       last 25 log lines:
       >           496|
       >
       >        … while calling 'update'
       >          at /nix/store/j2hk3sasr23xdp6w671wmaq3b2pi5izv-source/pkgs/top-level/stage.nix:329:13:
       >           328|           update =
       >           329|             _:
       >              |             ^
       >           330|             abort "${lib.concatStringsSep "." attrPath} is disallowed from being used within Nixpkgs${
       >
       >        … while calling the 'abort' builtin
       >          at /nix/store/j2hk3sasr23xdp6w671wmaq3b2pi5izv-source/pkgs/top-level/stage.nix:330:13:
       >           329|             _:
       >           330|             abort "${lib.concatStringsSep "." attrPath} is disallowed from being used within Nixpkgs${
       >              |             ^
       >           331|               lib.optionalString (reason != null) ", because ${reason}"
       >
       >        error: evaluation aborted with the following error message: 'CuboCore.coregarage is disallowed from being used within Nixpkgs, because it has certain meta.problems whose kinds are disallowed: {
       >          removal = {
       >            kind = "removal";
       >            message = "some message";
       >          };
       >        }'
       > Command exited with non-zero status 1
```
Maybe things got broken in a later force push?
