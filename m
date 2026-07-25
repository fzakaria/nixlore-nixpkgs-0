From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modular-services: add portable `process.environment`
Date: Sat, 25 Jul 2026 11:16:24 +0000
Message-ID: <518860.c5078285546@nixpkgs.nixlore.dev>
In-Reply-To: <518860@nixpkgs.nixlore.dev>
References: <518860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518860#issuecomment-5078285546
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @K900 for the revert.

-----

The root cause here is a missing public interface for the systemd integration, which was built against NixOS, not against systemd in isolation.
That made home manager depend on internal implementation files.
File paths are generally not considered to be part of this repo's public interface.

This also means that we should soon merge
- https://github.com/NixOS/nixpkgs/pull/507052
as the current situation feeds the misconception that paths can be depended on.

And of course we need to refactor out a systemd integration that isn't as coupled to NixOS, and give that a documented and tested interface that HM can use.
