From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] aliases: clean up
Date: Mon, 27 Oct 2025 18:45:21 +0000
Message-ID: <456065.c3452796157@nixpkgs.nixlore.dev>
In-Reply-To: <456065@nixpkgs.nixlore.dev>
References: <456065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456065#issuecomment-3452796157
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve dropped the commit to add warnings to aliases that are new in 25.11, since that has the usual awkwardness relating to the overlapping support periods of unstable, stable, and oldstable.

The only remaining decision is whether we want to go through a warning period for the long history of aliases from 25.05 and prior, or whether we’re okay making them throw immediately. I favour going straight to throws, because the replacements are already available in all supported versions, and it will result in much less churn when migrating things to structured aliases. We do already often add similar renames as throws from the get go. With structured aliases we’ll get an automatic transition through silent, warning, throw, and removal, so we won’t build up as big a backlog over time.
