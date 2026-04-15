From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helix: add withGrammars selector and make helix-unwrapped an alias
Date: Wed, 15 Apr 2026 21:12:27 +0000
Message-ID: <510335.c4255515096@nixpkgs.nixlore.dev>
In-Reply-To: <510335@nixpkgs.nixlore.dev>
References: <510335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510335#issuecomment-4255515096
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is structured pretty strangely. Generally for `package` and `package-unwrapped` duals, the `-unwrapped` package would do most of the work with building and setting up wrappers. Then the common `package` would just be some "default" wrapped package. 

Your version has an `unwrapped` binding within the wrapped package and a few other oddities. And the use of `overrideAttrs` isn't needed as you have full control of the attrs, why not just set them how they need to be?
