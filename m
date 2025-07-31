From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetch-cargo-vendor-util: tolerate existing dirs
Date: Thu, 31 Jul 2025 05:47:11 +0000
Message-ID: <429681.c3138634205@nixpkgs.nixlore.dev>
In-Reply-To: <429681@nixpkgs.nixlore.dev>
References: <429681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429681#issuecomment-3138634205
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the issue is that two crates with the same name+version are present in the lockfile.

Your solution of just "tolerating" it is pretty dangerous, IMO, because you don't know which of the two packages are getting "priority".

Here's a proper solution:
https://github.com/NixOS/nixpkgs/pull/387337
