From: "Max-42" <Max-42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] draft: vscode: fix ripgrep path for newer versions
Date: Tue, 10 Nov 2026 00:29:22 +0000
Message-ID: <585147.c6755323818@nixpkgs.nixlore.dev>
In-Reply-To: <585147@nixpkgs.nixlore.dev>
References: <585147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585147#issuecomment-6755323818
X-GitHub-Login: Max-42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 @sarahec I think you may have missed the linked issue: https://github.com/NixOS/nixpkgs/issues/584492.

To summarize: Starting with VS Code 1.122, Microsoft changed the location of the bundled ripgrep binary. This is documented in the upstream issue: https://github.com/microsoft/vscode/issues/318691.

This was already fixed on unstable, where everything was working fine. I simply didn't realize that the corresponding workaround was still missing from 26.05. That's why I didn't include it in https://github.com/NixOS/nixpkgs/pull/580502. This was clearly my mistake, although it also went unnoticed during the package review.

That is precisely what this PR was intended to address.

However, before this additional fix could be merged, @dotlambda reverted my previous PR (which did not yet include the workaround) in https://github.com/NixOS/nixpkgs/pull/585279. As a result, we are now left with this PR, which on its own no longer really makes sense.

Versions prior to 1.122 did not require this workaround, which is probably why it was never backported to 26.05 and only existed on unstable.

I completely understand why my previous PR was reverted. 

Given how much has changed in the meantime, I think the cleanest approach is to wait until https://github.com/NixOS/nixpkgs/pull/585343 reaches unstable and then prepare a completely new backport containing both the workaround and the update to VS Code 1.145.2.

Therefore, I propose closing this PR for now and starting over in a few days, once #585343 has been merged.

To be honest, I don't have the energy to keep updating and rebasing this PR every time something changes. I'd rather come back with a clean, complete backport that addresses everything properly.

Thanks for your understanding.
