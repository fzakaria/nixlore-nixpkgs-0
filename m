From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/utils: Add support for LoadCredential= with genJqSecretsReplacementSnippet
Date: Thu, 06 Nov 2025 18:55:06 +0000
Message-ID: <453185.r3430005632@nixpkgs.nixlore.dev>
In-Reply-To: <453185@nixpkgs.nixlore.dev>
References: <453185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453185#pullrequestreview-3430005632
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for taking so long. The two commits should be squashed so everything evaluates correctly at every commit.
How about adding a new `genJqSecretsReplacement` function and setting
```nix
genJqSecretsReplacementSnippet = set: output: (genJqSecretsReplacement { } set output).script
```
so that existing NixOS modules don't have to be changed at all?
Also, do you mind implementing this for Immich or should I push a commit to your branch doing so?
