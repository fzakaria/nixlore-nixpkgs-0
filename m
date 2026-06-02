From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTest.gitlab.runner: improvements and refactor
Date: Tue, 02 Jun 2026 16:28:17 +0000
Message-ID: <520953.c4604485487@nixpkgs.nixlore.dev>
In-Reply-To: <520953@nixpkgs.nixlore.dev>
References: <520953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520953#issuecomment-4604485487
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@leona-ya: To give some more references: Everything which is needed to be done, if nobody wants to maintain the complex runner anymore:

- remove the `podman` entry here: https://github.com/gabyx/nixpkgs/blob/eda099df71bc98a88041aa9e3eaaba58e099a314/nixos/tests/gitlab/runner.nix#L40
- delete the this [folder](https://github.com/NixOS/nixpkgs/tree/master/nixos/tests/gitlab/runner/podman-runner)

and the complex runner is gone.

I care about this setup, because we use it in production.

## Test concerns:

- This podman runner makes some use of NixOS, uses dockertools to build images, register OCI containers etc. So it will break if changes are made to these things. But as said we can always disable the podman runner temporarily and  the test should pass easily. 

Does somebody know how to get notified if a test breaks? I guess the gitlab maint. team gets notified over issues or CI?
