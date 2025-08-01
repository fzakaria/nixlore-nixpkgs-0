From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.modules: Add hint when using `config` in `imports`
Date: Fri, 01 Aug 2025 20:08:25 +0000
Message-ID: <430204.c3145651792@nixpkgs.nixlore.dev>
In-Reply-To: <430204@nixpkgs.nixlore.dev>
References: <430204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430204#issuecomment-3145651792
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would be valuable info, but I'm concerned that it will show up in cases where it shouldn't.
I've contemplated a new primop that would make this behavior conditional on whether some argument is a `tBlackhole`, i.e. whether it's involved in the current set of value/thunk objects that is under evaluation. I believe that would make the message reliable, and we'd also have the opportunity to make it pop out to the user instead of hiding it in the trace.
- https://github.com/NixOS/nix/issues/8629
