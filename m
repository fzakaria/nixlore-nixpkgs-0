From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opensnitch: remove IFD
Date: Sat, 16 May 2026 17:27:24 +0000
Message-ID: <521022.c4467609634@nixpkgs.nixlore.dev>
In-Reply-To: <521022@nixpkgs.nixlore.dev>
References: <521022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521022#issuecomment-4467609634
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In principle i agree with removing IFD. I've been meaning to do this myself for a while.
~~However, i disagree with the approach. I would *prefer* generating a config json via `jq` to merge explicit config done in NixOS config with implicit config pulled from package default.~~ **Sorry i am blind, my bad!!!** This can happen either in its own (uncached) trivial derivation, or even at runtime in ExecStartPre.

Currently the merging is done by importing the json into nix, overriding things in nix, and reexporting. Doing the config merging outside nix would avoid IFD while also not posing the issues of drift.
