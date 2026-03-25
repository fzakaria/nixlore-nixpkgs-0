From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-25.11] openbao: 2.4.4 -> 2.5.2
Date: Wed, 25 Mar 2026 20:12:45 +0000
Message-ID: <503487.c4129475617@nixpkgs.nixlore.dev>
In-Reply-To: <503487@nixpkgs.nixlore.dev>
References: <503487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503487#issuecomment-4129475617
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openbao/openbao/releases/tag/v2.5.0 does contain a breaking change, but it's one that has been announced almost a year ago in https://github.com/openbao/openbao/releases/tag/v2.3.1, https://openbao.org/docs/deprecation/unauthed-rekey/ and is mentioned all over the OpenBao's own documentation.

While this breaking change is the reason why #487003 hasn't been backported earlier, it shouldn't affect most users in practice. If anything, this fixes another silly vulnerability, as outlined in the deprecation notes.

Backporting #487003 allows us to also backport #493410 and #503485, both of which fix much more severe security issues.

Currently waiting for #503485 to be merged.
