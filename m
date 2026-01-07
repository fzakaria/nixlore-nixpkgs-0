From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua5_5: update tests
Date: Wed, 07 Jan 2026 22:01:56 +0000
Message-ID: <477873.c3720988497@nixpkgs.nixlore.dev>
In-Reply-To: <477873@nixpkgs.nixlore.dev>
References: <477873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477873#issuecomment-3720988497
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran `nix build --no-link -f. lua5_5.tests` locally (duplicated the relevant commits on master to be able to use cached builds) and it passes now.

A bunch of Lua packages are broken for Lua 5.5, because:

- A. Many still have a `< 5.5` upper bound in their Lua version constraint.
- B. There are some Lua packages written in C that *don't have a `< 5.5` upper bound* (e.g. LuaFileSystem), but won't compile with Lua 5.5 headers.
