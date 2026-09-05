From: "EnovaMaker" <EnovaMaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tandoor-recipes: add secretKeyFile option
Date: Sat, 05 Sep 2026 10:51:32 +0000
Message-ID: <553045.c5551278485@nixpkgs.nixlore.dev>
In-Reply-To: <553045@nixpkgs.nixlore.dev>
References: <553045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553045#issuecomment-5551278485
X-GitHub-Login: EnovaMaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two things in the credential path, both visible in the diff.

**The `-z` test in `start` makes the option inert.** `[ -z
"${CREDENTIALS_DIRECTORY}/tandoor_secret_key" ]` tests whether the
*string* is empty, and that string is never empty — it always contains
at least `/tandoor_secret_key`, even when `CREDENTIALS_DIRECTORY` is
unset. So the branch never runs, `SECRET_KEY` is never exported, and
gunicorn starts without it. Nothing fails visibly, which is what makes
it worth catching here. `[ -r "${CREDENTIALS_DIRECTORY}/tandoor_secret_key" ]`
is the test that does what the code reads as doing.

**`secretKeyFile` has no `default`, so it becomes mandatory.** With
`LoadCredential` referencing it unconditionally, any configuration with
`services.tandoor-recipes.enable = true` that does not set the new
option stops evaluating — configurations with the service disabled are
unaffected, since `config` here is gated by `lib.mkIf cfg.enable`. The
release note reads as an addition ("now has a secretKeyFile option")
rather than a breaking change. If making
it required is intended, the note is where to say so; if not,
`nullOr path` with a `default = null` and an `optional` on the
`LoadCredential` keeps existing configurations working.

Disclosure: this review was drafted with LLM assistance (Claude Opus 5,
via Claude Code). I read the diff and have not built or run this
module — the two findings above are claims about the code as written,
and I would want them checked rather than taken on trust. The nitpick
below is a documentation-rendering convention, not something I ran.

nitpick (non-blocking): `example = "config.age.secrets.tandoor-secret-key.path"`
renders as a plain quoted string in the generated docs;
`lib.literalExpression` is the idiomatic form for a Nix-expression example.
