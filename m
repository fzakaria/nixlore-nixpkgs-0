From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tableaunoir: init at 0.1-unstable-2026-03-11
Date: Tue, 14 Apr 2026 09:21:01 +0000
Message-ID: <494879.c4242756510@nixpkgs.nixlore.dev>
In-Reply-To: <494879@nixpkgs.nixlore.dev>
References: <494879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494879#issuecomment-4242756510
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tend to not write code that I don't understand, hopefully someone can help me understand ?

Good to hear! Keep up the good work :))

I've asked around, and I agree that this is poorly documented. Especially for something that many (new) contributors will have questions about. 

`__structuredAttrs` [changes the way that the derivation attributes are passed to the builder](https://nixos.mayflower.consulting/blog/2020/01/20/structured-attrs/). If set to true, they are passed as proper bash data types, not piles of strings. 
This means that builders can reason better about the types of attributes, and don't have to resort to the default of janky string parsing.  `__structuredAttrs` can't be implicitly set to true, because that will break said janky string parser builders.
