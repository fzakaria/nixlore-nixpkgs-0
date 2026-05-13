From: "dbeecham" <dbeecham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pg_textsearch: 1.1.0 -> 1.2.0
Date: Wed, 13 May 2026 21:56:35 +0000
Message-ID: <519813.rc3237688943@nixpkgs.nixlore.dev>
In-Reply-To: <519813.rc3237430719@nixpkgs.nixlore.dev>
References: <519813@nixpkgs.nixlore.dev> <519813.rc3237430719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519813#discussion_r3237688943
X-GitHub-Login: dbeecham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pg_textsearch.nix b/pkgs/servers/sql/postgresql/ext/pg_textsearch.nix
> @@ -8,36 +8,13 @@
> [...]
> -    '';
> -    asserts = [
> -      {
> -        query = "SELECT count(*) FROM documents ORDER BY content <@> 'nix' LIMIT 10";
> -        expected = "2";
> -        description = "BM25 index can be queried successfully.";
> -      }
> -    ];

It's broken. Selecting `count(*)` is not valid here. I didn't verify enough when I set up the tests - I was too excited over becoming a maintainer in nixpkgs. Even if it was possible, having worked with this extension now, the idea of the test is not super reasonable to begin with. I'd rather set up a new proper test.
