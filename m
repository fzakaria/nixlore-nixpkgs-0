From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchFrom{GitHub, Codeberg, Gitea}: allow overriding function name
Date: Mon, 15 Jun 2026 06:18:27 +0000
Message-ID: <487838.c4705100939@nixpkgs.nixlore.dev>
In-Reply-To: <487838@nixpkgs.nixlore.dev>
References: <487838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487838#issuecomment-4705100939
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I recall why I chose `providerName`. The default `name` will have a `"github"` suffix when `config.fetchedSourceNameDefault` is set to `"full"`, which can't be changed with `functionName`.

https://github.com/NixOS/nixpkgs/blob/f673ff6938627334e95a146753175e583ac3b8e1/pkgs/build-support/fetchgithub/default.nix#L219-L221

> I want to cover any potential usage inside function not named fetchFrom<provider>.

This is quite valid. I created PR #531707 and add `providerName` alongside `functionName`, and make `functionName` default to `"fetchFrom${providerName}"`.
