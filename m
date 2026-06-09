From: "hfxbse" <hfxbse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/haproxy: don't check config
Date: Tue, 09 Jun 2026 10:23:05 +0000
Message-ID: <512679.r4457670356@nixpkgs.nixlore.dev>
In-Reply-To: <512679@nixpkgs.nixlore.dev>
References: <512679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512679#pullrequestreview-4457670356
X-GitHub-Login: hfxbse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I agree that the check right before the service starts is redundant and can be dropped. A quick sanity check applying these changes to my use cases confirms everything works as intended.

I briefly looked into [build-time checking](https://github.com/NixOS/nixpkgs/commit/ade24d2bb654a05e1523ed81475acec43e8b2b62), but even a common use case like a trust proxy would fail without some non-trivial mocking of the certificate file paths. Since it’s pretty much unusable in most cases without that mocking, build-time checks can be in a separate PR.

One nitpick, could the commit message summary be a bit more specific? Something like "nixos/haproxy: drop redundant and faulty config check" would capture the intent more clearly.

Reviewed-by: hfxbse <hfxbse@users.noreply.github.com>
