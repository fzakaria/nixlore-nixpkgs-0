From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib.meta.getDarwinApp{,'}: init
Date: Sat, 28 Nov 2026 17:57:48 +0000
Message-ID: <539500.c7243422207@nixpkgs.nixlore.dev>
In-Reply-To: <539500@nixpkgs.nixlore.dev>
References: <539500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539500#issuecomment-7243422207
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

anyone mind writing up some docs on this? i'm getting PRs against my packages to add this meta field and have pretty much no way to judge them. my main confusion, coming from a mac-naive maintainer:

how does `meta.mainDarwinApp` differ, in functionality, from `meta.mainProgram`? is an "app" conceptually the same as an "executable" (directly executable), or is it more similar to a .desktop file (a metadata bundle including the executable name/path plus icon, description, etc)? or is it something more fundamentally different?

if it fits into an existing abstraction (like executables, or desktop files), i'd prefer to lean into that (e.g. populate `meta.mainApplication` with a .desktop file path on Linux, a .app path on Mac, etc; or just enforce a uniformity between `meta.mainProgram` and the "application" name such that the latter's derivable). if it's a bespoke concept which exists only on mac and has no reuse value for other platforms, that's fine, but i'd like it explained more somewhere to help inform future additions/changes to the checked `meta` fields.
