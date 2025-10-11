From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Sat, 11 Oct 2025 13:18:03 +0000
Message-ID: <450864.rc2422833316@nixpkgs.nixlore.dev>
In-Reply-To: <450864.rc2422679485@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev> <450864.rc2422679485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2422833316
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/get-teams.sh b/ci/get-teams.sh

> "Value judgement" here is how you might value the testability/development workflow of node better, but I value the simplicity/runnability of bash more. There's more arguments to be made for either, but there's no clear winner, and our [community values](https://nixos.org/values/) also don't give a clear direction on this.

This is no value judgement. Testability or the development workflow are not even the primary reasons, why we started the migration - we didn't have any of that initially, and testability was actually *worse* than with bash scripts.

The main reasons were:
- Writing CI stuff in bash is more risky in terms of injection - while this *can* be abused with github-script, too, it's far less likely because it's not common at all.
- Reducing the dependency footprint on other actions is easier to do when we use github-script throughout - because some thing are much easier to implement in github-script compared to bash.
- Not sure whether there were more, it's been a while. But in general, the github-script code is also much easier to read and understand, especially when things become more complex.

I have worked hard over months to increase the quality of GHA CI and one part of that was to rewrite stuff in github-script. Merging in new bash code works *against* all these goals.

(this also applies to adding a new 3rd party dependency in `peter-evans/create-pull-request`, which we should not do if not absolutely required)
