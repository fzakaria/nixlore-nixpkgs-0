From: "langsjo" <langsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv: assert that `env` is an attrset
Date: Thu, 17 Jul 2025 23:30:10 +0000
Message-ID: <426211.c3085827992@nixpkgs.nixlore.dev>
In-Reply-To: <426211@nixpkgs.nixlore.dev>
References: <426211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426211#issuecomment-3085827992
X-GitHub-Login: langsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philiptaron there are some Ruby packages which have a pattern of `env = bundlerEnv { ... }`, which creates a derivation (which is why the nixpkgs-vet check failed). Don't know anything about Ruby, but seems that they just used `env` as the name of a variable, not to create env vars. Changing the name from `env` to something else fixed it and the derivations build. Should I add another commit making this change to those packages?
