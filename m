From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: add secretSettings option
Date: Sat, 11 Oct 2025 18:12:59 +0000
Message-ID: <448238.c3393560497@nixpkgs.nixlore.dev>
In-Reply-To: <448238@nixpkgs.nixlore.dev>
References: <448238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448238#issuecomment-3393560497
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just FYI: We have `utils.genJqSecretsReplacementSnippet` in nixpkgs which allows specifying secrets in the normal freeformType options using `._secret = "/path/to/file"` on any option. This is much simpler to use and has the advantage that you can hide both values and JSON subtrees in a secret file but the "disadvantage" that the process still needs read access to the original secret files (i.e. the LoadCredentials setup is not a part of that script).

I've seen a lot of these custom secret injector scripts in modules recently, maybe we should decide on a recommended way to do this sort of thing since it seems to come up quite often.

Example: https://github.com/NixOS/nixpkgs/blob/0b4defa2584313f3b781240b29d61f6f9f7e0df3/nixos/modules/services/web-apps/ente.nix#L209
