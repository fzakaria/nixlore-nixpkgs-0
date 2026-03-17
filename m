From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.modules: default to `emptyValue`
Date: Tue, 17 Mar 2026 19:16:18 +0000
Message-ID: <500104.c4077418842@nixpkgs.nixlore.dev>
In-Reply-To: <500104@nixpkgs.nixlore.dev>
References: <500104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500104#issuecomment-4077418842
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If i understand this change correctly: 

Currently the following types define an `emptyValue.value`

- `attrs attrsWith  list nullOr submoduleWith `
- `coercedTo unique` (only pass through)

This would mean even if the user doesn't define a default, it would treat the emptyValue from the type like a default value.

Breaking potentially only people who rely on a `tryEval` catching the throw in the else here. (Which is arguable brittle and leaky)

So i think this is fine. It saves people from defining a default, improving ergonomics. I don't think anyone would break from this. :+1: 

The only question in my mind now: would this show as option is "required" in the documentation?
