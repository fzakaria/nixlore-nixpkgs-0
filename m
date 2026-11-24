From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nnd: use the default rustPlatform, fix static build
Date: Tue, 24 Nov 2026 16:59:28 +0000
Message-ID: <589914.c7138518118@nixpkgs.nixlore.dev>
In-Reply-To: <589914@nixpkgs.nixlore.dev>
References: <589914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589914#issuecomment-7138518118
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, don't call `pkgsStatic` to get static versions of libraries. It results in part of the binary being linked with glibc and another part with musl. Which is quite bad.
