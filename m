From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats.javaProperties: fix cross-compilation
Date: Fri, 05 Dec 2025 22:18:34 +0000
Message-ID: <468123.c3618809727@nixpkgs.nixlore.dev>
In-Reply-To: <468123@nixpkgs.nixlore.dev>
References: <468123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468123#issuecomment-3618809727
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`with` is a bit risky. If for whatever reason the file gets a `jq` in its top function scope, it silently overrides the `with`.

Your solution with `callPackage` is more explicit, so I prefer that.
