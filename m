From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/76] home-assistant: 2026.3.4 -> 2026.4.0
Date: Wed, 01 Apr 2026 18:00:06 +0000
Message-ID: <504899.c4171967285@nixpkgs.nixlore.dev>
In-Reply-To: <504899@nixpkgs.nixlore.dev>
References: <504899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504899#issuecomment-4171967285
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > home-assistant.tests.components.sonos fails
> 
> It's far from the only one.

Hmmm, it just seems to be super flaky together with 3 other tests. When deploying it just went through with no error... I use this to validate my enabled components:

```nix
system.checks = map (comp: (pkgs.home-assistant.tests.components // {
  "picotts" = pkgs.emptyDirectory; # has no test
}).${comp}) config.services.home-assistant.extraComponents;
  ```
