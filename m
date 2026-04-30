From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: deno
Date: Thu, 30 Apr 2026 10:45:29 +0000
Message-ID: <511900.c4351785284@nixpkgs.nixlore.dev>
In-Reply-To: <511900@nixpkgs.nixlore.dev>
References: <511900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511900#issuecomment-4351785284
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://nixpkgs-tracker.ocfox.me/?pr=514057

At a high level `nixpkgs-unstable` is pretty much just what's hit master and made it through a build on hydra.
`nixos-unstable` is pretty much the same but has additional builds for nixos tests.

If you're on NixOS you should follow the `nixos-unstable` channel because the program/utility could build but the config could be broken or a specific usecase could be known-bad as demonstrated by the tests failing

https://github.com/user-attachments/assets/01489a5b-0471-49cc-88aa-d031f2867ac4

This page at a high level shows periods where a channel was/is blocked and when it last updated
https://status.nixos.org/

This grafana dashboard can show time between channel progressions
https://grafana.nixos.org/goto/cfkn5rpg0q5tsb?orgId=1

https://github.com/user-attachments/assets/ce917c5c-75fd-4ff2-9815-9f10129a6342

`nixos-unstable-small` can progress faster than even `nixpkgs-unstable` even with additional nixos tests because it's only a subset of nixpkgs. Good for minimal servers or edge devices. If you need lots of packages or a complex config you can end up building programs/utilities yourself or missing out on important nixos tests.

It's not possible to predict exactly how far behind `nixpkgs-unstable` the `nixos-unstable` channel will be. There could be lots of `nixos-unstable` only tests that repeatedly fail and freeze the channel for a long time.
In most cases it should be quite quick

There was a decent sized freeze recently but that was to `nixpkgs-unstable` instead:

https://github.com/user-attachments/assets/37fcf149-b62f-445e-bfc8-16ceb09b9b3e
