From: "dafitt" <dafitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/asterisk: allow merging confFiles definitions
Date: Sat, 28 Nov 2026 17:25:35 +0000
Message-ID: <584388.c7243006658@nixpkgs.nixlore.dev>
In-Reply-To: <584388@nixpkgs.nixlore.dev>
References: <584388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584388#issuecomment-7243006658
X-GitHub-Login: dafitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you mean lib.generators, e.g. lib.generators.toINI?

I agree that a structured configuration format would be beneficial. However, Asterisk's configuration syntax also supports duplicate section names, repeated keys, template inheritance and order-dependent directives, so a generic INI generator might not be sufficient. Also Asterisk's configuration is close to INI but not 100% INI; e.g. `extensions.conf`: `exten => s,1,NoOp()`.

The intention of this PR is to keep confFiles as a raw configuration interface while allowing multiple modules to contribute to the same file. Ordering can still be controlled using lib.mkBefore, lib.mkAfter or lib.mkOrder.

I could extend the option's documentation to explicitly state that configuration fragments are concatenated without any semantic merging and that users are responsible for ensuring the correct ordering and section boundaries.
