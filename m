From: "golddranks" <golddranks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lima-additional-guestagents: remove unused inputs
Date: Thu, 15 Jan 2026 08:01:21 +0000
Message-ID: <479581.c3753349539@nixpkgs.nixlore.dev>
In-Reply-To: <479581@nixpkgs.nixlore.dev>
References: <479581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479581#issuecomment-3753349539
X-GitHub-Login: golddranks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this a proper place to report this, but currently `lima-additional-guestagents` is hard to use. If I start a shell with both: `nix shell nixpkgs#lima nixpkgs#lima-additional-guestagents`, `limactl` is unable to find the guest agents, as they have different prefixes, something that the `lima` package doesn't expect. There is the option of `withAdditionalGuestAgents` that enables the main `lima` to find the guest agents, but this doesn't seem to work with the `nix shell nixpkgs#lima` syntax.

I'm currently working around this by having a flake:

```
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs";

  outputs =
    { nixpkgs, ... }:
    {
      packages.aarch64-darwin.lima = nixpkgs.legacyPackages.aarch64-darwin.lima.override {
        withAdditionalGuestAgents = true;
      };
    };
}
```

But having a flake just for this seems suboptimal. Is there some refactor that could be done to improve the situation?
