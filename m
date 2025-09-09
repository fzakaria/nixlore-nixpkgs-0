From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.cc-wrapper.supported: update list of aliases
Date: Tue, 09 Sep 2025 19:05:46 +0000
Message-ID: <441108.c3271945684@nixpkgs.nixlore.dev>
In-Reply-To: <441108@nixpkgs.nixlore.dev>
References: <441108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441108#issuecomment-3271945684
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We might not even need to replicate the throw in `_alias` - a boolean should be enough. The error message from `callPackage` would then just be "You are using an alias here, but you shouldn't be!".

The whole `_alias` magic value doesn't work. It leads to infinite recursion, because callPackage needs to evaluate all arguments at least as far as knowing whether `_alias` even exists...
