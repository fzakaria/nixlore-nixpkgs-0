From: "kim366" <kim366@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orca-slicer: 2.3.1 -> 2.3.2
Date: Tue, 10 Mar 2026 07:59:19 +0000
Message-ID: <480799.c4029418515@nixpkgs.nixlore.dev>
In-Reply-To: <480799@nixpkgs.nixlore.dev>
References: <480799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480799#issuecomment-4029418515
X-GitHub-Login: kim366
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, with RC2 we are nearing release. @TheStachelfisch's definition looks good.

There is one question I want cleared up, though: how does Nix deal with depencency versions?

nixos-unstable has OpenCV at 4.13.0. OrcaSlicer expects 4.6.0. That is multiple minor versions off.

I don't like the idea of using different dependency versions (and not having them pinned!; this makes this whole definition not feel very pure), especially since Nix has the unique ability to have multiple versions coexist. It is unfortunate that there is no neat system for keeping all version in nixpkgs (even though they are part of the git history).

The question is relevant for choosing the Boost version. I chose 1.8.7 because that is what some Python library used by Orca Slicer is using and with other versions I got a warning about this mismatch.

I believe, we should either use Orca Slicer's boost version (thus making my patch redundant) or choose the newest. If we choose the newest for things like OpenCV, then this is reasonable here.

Thoughts?
