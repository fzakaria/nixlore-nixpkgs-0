From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Passage: Add plugin passthru
Date: Thu, 25 Jun 2026 17:19:29 +0000
Message-ID: <524417.c4802315209@nixpkgs.nixlore.dev>
In-Reply-To: <524417@nixpkgs.nixlore.dev>
References: <524417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524417#issuecomment-4802315209
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Do we actually need to rebuild the entire infrastructure, including all package definitions?
> 
> No package definitions can theoretically be taken from pass. The problem is however that when I tested it, none of these did include the commits that allowed compatibility with passage. I included it mainly so it is easier to reproduce the pr.
> 
> I did thought about updating the extensions first, but that seemed to me like a chicken and egg problem. Should I do that first?

I would go this route. Update pass extensions (provided new versions don't break pass proper), then you can make `pass` a parameter of `passage` (so you can use `pass.extensions`). Actually, `pass` already has `withExtensions`, but it hard-codes `pass` fixpoint. So, you can modify

```
env = extensions: ... # in pass derivation with
# Do this instead:
env = lib.makeOverrideable ({ pass }: extensions: ... )
```

that would allow you to do 
```
passage.passthru.withExtensions = pass.withExtensions.override { pass = passage; }
```

Yes, it couples `pass` and `passage`, but I think it is least of evils.
