From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: enable startSession for run0
Date: Wed, 16 Sep 2026 01:48:01 +0000
Message-ID: <553446.c5690794974@nixpkgs.nixlore.dev>
In-Reply-To: <553446@nixpkgs.nixlore.dev>
References: <553446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553446#issuecomment-5690794974
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is breaking stc for me, as I run servers against nixos-unstable-small. I run stc through run0, and this is causing root to show up in the list of users for logind. It seems like the expectation is that /run/user/0 wouldn't exist and that would cause root to be skipped, but that's not the case in my experience: /run/user/0 does exist, so stc does try to reload user units, and it can't open a dbus connection when it does. It seems like stc needs additional fixes here.
