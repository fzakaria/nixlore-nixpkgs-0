From: "nyakase" <nyakase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bluesky-pds: Regular crashes from better_sqlite3
Date: Wed, 19 Aug 2026 06:37:42 +0000
Message-ID: <554101.c5338464817@nixpkgs.nixlore.dev>
In-Reply-To: <554101@nixpkgs.nixlore.dev>
References: <554101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554101#issuecomment-5338464817
X-GitHub-Login: nyakase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Google gemini suggests this is due to a version mismatch in the `node` version `better_sqlite.node` was built with.

For me these crashes stopped when I swapped to Node 22 like so:

```nix
services.bluesky-pds.package = pkgs.bluesky-pds.override { nodejs_24 = pkgs.nodejs_22; };
```

I haven't taken the time to look into the root cause either, but after doing this my PDS has been up for three days, before it would explode every few minutes. You could try it as a workaround as well.
