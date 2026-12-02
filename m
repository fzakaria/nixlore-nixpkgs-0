From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age: 1.3.2 -> 1.4.0
Date: Wed, 02 Dec 2026 16:17:22 +0000
Message-ID: <596128.c7351724794@nixpkgs.nixlore.dev>
In-Reply-To: <596128@nixpkgs.nixlore.dev>
References: <596128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596128#issuecomment-7351724794
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Maybe it should get release notes? This is a pretty major change. And `age-keygen` will not generate classical keys anymore unless explicitly passed `-pq=false`, per the updated [manpage](https://htmlpreview.github.io/?https://github.com/FiloSottile/age/blob/main/doc/age-keygen.1.html).
> 
> Hm, probably a good idea. Perhaps we should also reconsider whether to backport this due to potentially breaking stuff or whether we prioritize security here...

I think we should backport. age 1.4 and rage 0.13 switch to v2 tag stanzas because the old ones let anyone link files encrypted to the same hardware key. IMO this is enough justification to backport, even ignoring all of the PQ changes.

age and rage (https://github.com/NixOS/nixpkgs/pull/596232) need to be backported together, since rage 0.12 can't read age 1.4's default (age1pq1) keys

We should then also backport https://github.com/NixOS/nixpkgs/pull/596287 since age-plugin-se 0.2.1 can't decrypt v2 tag stanzas

`age-plugin-tpm` is affected too and will probably get the `p256tagv2` half of the fix soon (https://github.com/Foxboron/age-plugin-tpm/issues/51). IMO we should just backport that later and not block age and rage on it
