From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/seerr: use lib.mkStateRevisionOption
Date: Mon, 13 Apr 2026 05:49:40 +0000
Message-ID: <509450.c4234139229@nixpkgs.nixlore.dev>
In-Reply-To: <509450@nixpkgs.nixlore.dev>
References: <509450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509450#issuecomment-4234139229
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great to see a PR on this. I love the idea, as I've said before. Whether it ultimately ends with abolishing stateVersion entirely, or that turns out to be an unrealistic goal, this is a step in the right direction either way.

The one problem I see with the architecture here is that the future tooling for managing migration will almost certainly want access to those docstrings describing how to migrate, and the current architecture doesn't expose them where the tooling would be able to get at them. Ideally, that information would be right alongside the state version numbers in `system.moduleStateVersions`.
