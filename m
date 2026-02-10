From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fish: add `ignoredCompletionPackages` option
Date: Tue, 10 Feb 2026 15:59:41 +0000
Message-ID: <488867.c3878865620@nixpkgs.nixlore.dev>
In-Reply-To: <488867@nixpkgs.nixlore.dev>
References: <488867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488867#issuecomment-3878865620
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd rather have 1 option (completionPackages).

One option isn't enough due to how the module system merges lists. I think we need two options, `extraCompletionPackages` and `ignoredCompletionPackages`. Concatenate `extraCompletionPackages` with `environment.systemPackages`, then [`lib.remove`](https://noogle.dev/f/lib/remove) `ignoredCompletionPackages` from the resulting list.
