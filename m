From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [Backport 25.05] teleport_18: init at 18.1.1; teleport_16: 16.5.13 -> 16.5.15; teleport_17: 17.5.4 -> 17.7.3; teleport_18: 18.1.1 -> 18.2.0
Date: Thu, 18 Sep 2025 13:05:11 +0000
Message-ID: <441311.c3307347361@nixpkgs.nixlore.dev>
In-Reply-To: <441311@nixpkgs.nixlore.dev>
References: <441311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441311#issuecomment-3307347361
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We definitely don't _try_ to break it, but it's impossible to test all combinations. Here's the tracking issue for seeing if we can do better. 

- https://github.com/NixOS/nixpkgs/issues/404946 

There are some cases where breaking it is good. See this comment on that issue.

- https://github.com/NixOS/nixpkgs/issues/404946#issuecomment-3224060807

In this case, we need something like @wolfgangwalther's PR to make `lib.makeOverridable` propagate `.override` to solve this case, or implement a specific fix for these `by-name` packages.

- https://github.com/NixOS/nixpkgs/pull/441853
