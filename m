From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: add secretSettings option
Date: Sat, 04 Oct 2025 14:08:07 +0000
Message-ID: <448238.c3368286051@nixpkgs.nixlore.dev>
In-Reply-To: <448238@nixpkgs.nixlore.dev>
References: <448238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448238#issuecomment-3368286051
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another option, that doesn't need JQ at runtime, could be to have a free-form `secretSettings` like `settings`, and merge it with `settings` during nix evaluation, but replacing the values with stubs that `replace-secret` (or similar) uses.

One reason I prefer the jq approach is that it makes it easier to use `LoadCredential`: The placeholders people use for `replace-secret` are more likely to cause problems with string interpolation.
