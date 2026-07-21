From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/image/repart: add option for passing env
Date: Tue, 21 Jul 2026 20:24:35 +0000
Message-ID: <538774.r4748756396@nixpkgs.nixlore.dev>
In-Reply-To: <538774@nixpkgs.nixlore.dev>
References: <538774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538774#pullrequestreview-4748756396
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

To forward some of what was discussed on matrix a couple weeks ago:

I don't think this is the right approach. Setting arbitrary environment variables doesn't seem to be a use case that really makes sense for `systemd-repart`. And using environment variables to launder in a `postInstall` or other stdenv parameters seems like a misuse, based on [the `__structuredAttrs` documentation](https://nixos.org/manual/nixpkgs/stable/#var-stdenv-__structuredAttrs):

> Attributes intended to be exported as environment variables must be defined in the env attribute. Attributes that are local to the buildscript should be defined outside of env, to benefit from structured shell variables.

I'm sympathetic to the intended use case here, but I don't think this is the right design, and I don't want us to be stuck with an incoherent design in the name of working around the problem.
