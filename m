From: "jakob1379" <jakob1379@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbird: fix ssh rule for multiple clients
Date: Fri, 23 Oct 2026 06:32:26 +0000
Message-ID: <550440.c6358986135@nixpkgs.nixlore.dev>
In-Reply-To: <550440@nixpkgs.nixlore.dev>
References: <550440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550440#issuecomment-6358986135
X-GitHub-Login: jakob1379
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@saturn745 @loc, could one of you take a look when you have a moment? You maintain the `netbird` package, and the NixOS module has had no maintainer since #576261 dropped nazarewk (cc @nazarewk, in case you still want to weigh in).

Summary: the NetBird daemon's attempt to write `/etc/ssh/ssh_config.d/99-netbird.conf` can't work on NixOS (read-only `/etc` under `hardened`, a hardcoded shared path across suffixed clients, and a `ProxyCommand` pointing at the unwrapped binary). This PR sets `NB_DISABLE_SSH_CONFIG=true` by default and adds an opt-in `services.netbird.clients.<name>.ssh.enable` that generates a per-client `Match` block instead.

Status: rebased onto current master, squashed to a single commit, and `nixosTests.netbird` passes locally (both new subtests included). Happy to address any feedback.
