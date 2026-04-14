From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet10: not possible to run dotnet9 projects (can't find net core app 9)
Date: Tue, 14 Apr 2026 16:42:32 +0000
Message-ID: <464575.c4245616373@nixpkgs.nixlore.dev>
In-Reply-To: <464575@nixpkgs.nixlore.dev>
References: <464575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464575#issuecomment-4245616373
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JamieMagee it's a simple enough patch.  I had to manually backport it to 10.0.1xx, but that version applies to the current versions of 10 and 11.  The conflicting changes are pretty simple, so I'm not worried about maintaining different versions of it.

Upstream suggested using it until they come up with something, but to be honest I don't really understand what they're doing with https://github.com/dotnet/sdk/pull/52665 or whether it'll fully solve this problem.

There's also other weirdness with SDKs that this doesn't address.  If your /share/dotnet/sdk is a symlink, it'll use the target path to find the runtime.  This doesn't break things at the moment because our SDK packages always include a runtime, but it stops us from being able to fully split the runtime and sdk packages.
