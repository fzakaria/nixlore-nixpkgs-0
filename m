From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] various: fix builds and unbreak on darwin
Date: Sun, 01 Nov 2026 20:44:40 +0000
Message-ID: <581583.c6563638544@nixpkgs.nixlore.dev>
In-Reply-To: <581583@nixpkgs.nixlore.dev>
References: <581583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581583#issuecomment-6563638544
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most of these packages were originally marked as broken because they had been failing to build for years, or never built correctly in the first place. If some of them are finally working again, that's great! However, we need to be careful not to revert the broken ones.

To be honest, this PR really needs to be split into smaller chunks so it can be properly reviewed. I would love to test these thoroughly to verify that they actually function at runtime, not just build. 

I've personally marked hundreds of long-failing packages as broken, and while some might be working now due to tooling or dependency changes, others might just be flaky. Also, for the ones where tests are being disabled, we need to guarantee they actually work, which is something I'd like to check.

Batches of about 10 packages per PR would be a much more manageable amount. If you decide to keep this as one massive bulk PR, it is going to be extremely difficult to find a committer with the bandwidth to review and merge it.

I've looked through each package manually two times now, and every single commit was force-pushed again...
