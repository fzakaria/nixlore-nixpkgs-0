From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: fix downloadToTemp & hashedMirrors
Date: Fri, 26 Sep 2025 09:19:09 +0000
Message-ID: <445592.c3337580245@nixpkgs.nixlore.dev>
In-Reply-To: <445592@nixpkgs.nixlore.dev>
References: <445592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445592#issuecomment-3337580245
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Let's make the derivation exit 1 in this case. It's a programming error to specify this combo, as it will always fail; we shouldn't try to make specifying dontFetch and downloadToTemp together work.

The user only specifies `downloadToTemp`; `skipPostFetch` is an internal variable that is set to `true` when using hashedMirrors. I think what we should do instead is disable `downloadToTemp` when trying `hashedMirrors`.
