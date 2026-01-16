From: "eliasvasylenko" <eliasvasylenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve systemd creds support for radicle
Date: Fri, 16 Jan 2026 07:52:07 +0000
Message-ID: <475836.c3758626812@nixpkgs.nixlore.dev>
In-Reply-To: <475836@nixpkgs.nixlore.dev>
References: <475836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475836#issuecomment-3758626812
X-GitHub-Login: eliasvasylenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The semantics of importcredential are quite different, it doesn't take a path it just takes a name (or glob, but we don't want that in the common case that we're configuring a single secret.) It then looks up the cred under well-known search paths.

Which is fine, but doesn't serve the 99% use-case imo of LoadCredential, where a nixos user just wants to pass a secret from some file under their control, without having to read any systemd docs, or even be aware that systems creds are used under the covers.

Even for nixos tests it won't work without rewriting them.
