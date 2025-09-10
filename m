From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.makeOverridable: propagate .override
Date: Wed, 10 Sep 2025 20:59:21 +0000
Message-ID: <441853.c3276535057@nixpkgs.nixlore.dev>
In-Reply-To: <441853@nixpkgs.nixlore.dev>
References: <441853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441853#issuecomment-3276535057
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well yes, but how do you integrate a multi-version package with a builder function into by-name?

I see these options:
- A default package with `.override`-able function args, or
- A builder function as a separate top-level attribute, which takes these things as arguments and is called explicitly from the versioned attributes.

Even if you use the builder function, it will end up the same - you need to deal with two `callPackage` calls and thus two `.override` layers.
