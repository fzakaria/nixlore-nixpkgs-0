From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beszel: 0.21.1 -> 0.21.2, build with no_self_update tag
Date: Sat, 14 Nov 2026 22:37:05 +0000
Message-ID: <587666.c6885291085@nixpkgs.nixlore.dev>
In-Reply-To: <587666@nixpkgs.nixlore.dev>
References: <587666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587666#issuecomment-6885291085
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why's this in checkFlags?

The `-tags=testing,no_ui` in `checkFlags` overrides `tags` during `go test`, so `no_self_update` has to be repeated there for the tests to see it. It only matters from 0.21.2 on, where upstream adds `TestUpdateDisabled` behind the tag; on 0.21.1 it's a no-op. I'll wait for the bump, rebase, and check that the tag actually does its job then.
