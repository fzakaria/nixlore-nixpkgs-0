From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {vscode-extensions.Google.gemini-cli-vscode-ide-companion,gemini-cli,gemini-cli-bin}: add warning
Date: Wed, 01 Jul 2026 22:32:55 +0000
Message-ID: <522364.c4860560583@nixpkgs.nixlore.dev>
In-Reply-To: <522364@nixpkgs.nixlore.dev>
References: <522364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522364#issuecomment-4860560583
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, it still fails:

```console
       >        error: evaluation aborted with the following error message: 'gemini-cli is disallowed from being used within Nixpkgs, because it has certain meta.problems whose kinds are disallowed: {
       >          removal = {
       >            kind = "removal";
       >            message = "gemini-cli will be deprecated and removed in a future release.";
       >          };
       >        }'
```

You've correctly updated the base branch. I've seen this kind of CI failure get fixed after https://github.com/NixOS/nixpkgs/pull/537051, but it's still stuck. Most likely we will need https://github.com/NixOS/nixpkgs/pull/537051 as a vscode extension depends on this package.
