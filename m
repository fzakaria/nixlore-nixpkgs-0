From: "lucperkins" <lucperkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_search: init at 0.21.8
Date: Tue, 10 Feb 2026 21:41:35 +0000
Message-ID: <477892.c3880879691@nixpkgs.nixlore.dev>
In-Reply-To: <477892@nixpkgs.nixlore.dev>
References: <477892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477892#issuecomment-3880879691
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jozuas Previously there was an error in Lindera that made it always try to fetch those external dictionaries in the `build.rs` logic no matter what, which is of course prohibited in the sandbox. That error in Lindera is fixed and `pg_search` now depends on the fixed version, which means that those dictionaries can be fetched with `fetchurl` instead. That was the initial hurdle.

I'm not yet sure how to overcome this current hurdle but I'm going to give it a shot this week.
