From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/radicle-ci-broker: add setting logLevel
Date: Fri, 04 Sep 2026 22:53:03 +0000
Message-ID: <559798.r5118429186@nixpkgs.nixlore.dev>
In-Reply-To: <559798@nixpkgs.nixlore.dev>
References: <559798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559798#pullrequestreview-5118429186
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hey, thanks for your contribution!

Instead of setting the `--log-level` cli flag I think we should rather set the `RUST_LOG` environment variable since this allows more fine-grained logging configuration (see `cib --help`). Then the `logLevel` option could simply be a `lib.types.str`, ideally with a sensible default like `info`. The `description` could of course still mention the most common configurations (i.e. the five log levels).
