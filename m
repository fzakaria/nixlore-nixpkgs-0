From: "ntninja" <ntninja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/firefox-syncserver: add PostgreSQL backend support
Date: Wed, 08 Apr 2026 19:39:33 +0000
Message-ID: <501943.r4077568475@nixpkgs.nixlore.dev>
In-Reply-To: <501943@nixpkgs.nixlore.dev>
References: <501943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501943#pullrequestreview-4077568475
X-GitHub-Login: ntninja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Since my independently developed version #507460 of this change was deemed a duplicate of this, I gave your version a review with things that are better in my version (some is better in yours).

> should we just compile for both mysql and PostgreSQL?

That is not possible, the source code is written in such a way that if you compile for both you’ll get a symbol clash.

For keeping having the PostgreSQL feature on SyncServer not enable MySQL on TokenServer, I have a small patch:
https://github.com/ntninja/nixpkgs/blob/8f8c170c8628ca864d41eb80078147f828cc37db/pkgs/by-name/sy/syncstorage-rs/01-syncserver-tokenserver-postgres-db.patch

Upstream is mostly happy with it, other than it breaking their CI script assumptions, will update soon hopefully:
https://github.com/mozilla-services/syncstorage-rs/pull/2194
