From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] markitdown: refactor dependencies
Date: Tue, 09 Jun 2026 15:57:05 +0000
Message-ID: <522839.c4661580002@nixpkgs.nixlore.dev>
In-Reply-To: <522839@nixpkgs.nixlore.dev>
References: <522839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522839#issuecomment-4661580002
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can only talk for `alpaca` since it's the only package I maintain here, but what is done here doesn't remove any features.

This patch breaks down `markitdown` so we can chose to only include the necessary and optional features without bringing in the full markitdown if it is not needed. So, this is not really the opposite of giving an `.override` interface for users who wants to trim down a package of some of it's optional features.

I'm not aware of a policy on how this should be done in practice, but if there is one it should be preferred.

As for the failing tests, `alpaca` passed on `x86_64-linux` last time I built this, it might be caused by a regression outside of this PR.
