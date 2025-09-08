From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plausible: `postFetch` `sed` expression doesn't edit in-place
Date: Mon, 08 Sep 2025 08:49:04 +0000
Message-ID: <440996.c3265255154@nixpkgs.nixlore.dev>
In-Reply-To: <440996@nixpkgs.nixlore.dev>
References: <440996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440996#issuecomment-3265255154
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> should be sed -i -e instead, since -ie creates a mix.exse instead of editing mix.exs in-place.

Yes, this is a bug and likely not the intention. But the in-place-edit is still applied correctly. It just also creates the backup with suffix. The backup file is ignored later. Luckily, the script works without the explicit `-e`. The `rustler` dependency is added, not removed, by the `sed`.
