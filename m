From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/stalwart: split config into separate file
Date: Sat, 02 Aug 2025 14:29:07 +0000
Message-ID: <427050.c3146539078@nixpkgs.nixlore.dev>
In-Reply-To: <427050@nixpkgs.nixlore.dev>
References: <427050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427050#issuecomment-3146539078
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The needs of tests and examples are not the same. The configuration here configures completely insecure TLS and should *never* be presented to users as an example. Either we make worse tests to ensure they serve as examples, or we make worse examples to ensure they serve as tests. In the happy case where they happen to coincide exactly, all that’s saved is a little copy‐pasting, and either NixOS test maintenance has to hold itself to an unexpected burden of keeping the test configuration a good and safe example, or test maintenance will result in bad and unsafe examples being presented to users. Even this already does not match that happy case, though. This is not a good idea and NixOS test internals cannot usefully be public API.
