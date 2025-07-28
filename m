From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/display-managers: tty1 everywhere
Date: Mon, 28 Jul 2025 15:23:53 +0000
Message-ID: <428972.c3127743380@nixpkgs.nixlore.dev>
In-Reply-To: <428972@nixpkgs.nixlore.dev>
References: <428972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428972#issuecomment-3127743380
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Stzx Waiting for `multi-user.target` probably works because it's very unlikely for a DM to take longer than that to appear, but I don't think there's any causal link there; DMs can be considered started (and therefore unblock the activation of `multi-user.target`) before they're visible.

> No DM test can pass! assert output == "/dev/null", "Getty was not disabled"

Oh I forgot to update that test after changing the PR to care about `autovt@` instead of `getty@` (I've fixed that in the gist now).
