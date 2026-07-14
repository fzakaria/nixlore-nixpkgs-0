From: "josephst" <josephst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] recyclarr: fix dotnetBuild and dotnetInstall race conditions by building single output
Date: Tue, 14 Jul 2026 14:22:02 +0000
Message-ID: <540119.c4970252934@nixpkgs.nixlore.dev>
In-Reply-To: <540119@nixpkgs.nixlore.dev>
References: <540119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540119#issuecomment-4970252934
X-GitHub-Login: josephst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking at this - between this problem and my previous fix (https://github.com/NixOS/nixpkgs/commit/ce565c33865dca787290db8f899727a6771226b4) I wanted to take a closer look at this. 

I think the problem is related to NETSDK1194 (per description: The "--output" option isn't supported when building a solution. Specifying a solution-level output path results in all projects copying outputs to the same directory, which can lead to inconsistent builds.)

So I think the best solution is to reenable multi-threaded building and keep using --output, while switching from building the entire solution to building a single output: `projectFile = "src/Recyclarr.Cli/Recyclarr.Cli.csproj";`. 

Separately, tests look broken and can be fixed with:

```
tests.version = testers.testVersion {
  package = finalAttrs.finalPackage;
  command = ''RECYCLARR_CONFIG_DIR="$TMPDIR/recyclarr" recyclarr --version'';
  version = "v${finalAttrs.version}";
};
```

Also used Codex 5.6 to help investigate this. Switching to building only Recycler.Cli has fixed the problems with building on both macOS aarch64 and Linux x86_64.
