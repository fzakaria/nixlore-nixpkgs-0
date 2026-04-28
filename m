From: "axodentally" <axodentally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.11] GNOME update 2026-01-27
Date: Tue, 28 Apr 2026 09:59:15 +0000
Message-ID: <505006.c4334200467@nixpkgs.nixlore.dev>
In-Reply-To: <505006@nixpkgs.nixlore.dev>
References: <505006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505006#issuecomment-4334200467
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`calls` failing to build in the runner is not related to this PR. The error is:
```
[483/483] Linking target tests/application
buildPhase completed in 2 minutes 49 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
bwrap: setting up uid map: Permission denied
``` 
indicating in was built, but some things with bubblewrap are broken. 
The same error also got thrown in these PRs: https://github.com/NixOS/nixpkgs/pull/505842, https://github.com/NixOS/nixpkgs/pull/489654 (different package, but same error), https://github.com/NixOS/nixpkgs/pull/505099 (here, the same commits got merged in another PR and that produces no error for `calls` in hydra).

I currently have no NixOS system available to test this manually and the ubuntu throws the same bubblewrap error when trying to review because of app armor policies or something.

You should not see any build errors when reviewing on NixOS
