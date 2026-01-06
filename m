From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] cygwin: add a system builder with a working nix
Date: Tue, 06 Jan 2026 01:38:30 +0000
Message-ID: <447520.c3712762029@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520#issuecomment-3712762029
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a channel you recommend using with this?

Only this branch is really usable for building anything _on_ cygwin.  Can you just add `corngood/nixpkgs/cygwin-wip` as a channel?  I usually use flakes, so I'd either do something like:

```
nix build github:corngood/nixpkgs/cygwin-wip#hello
```

or you can build the tarball with something like:

```
nix build --impure --expr '((builtins.getFlake ("git+file://" + toString ./.)).lib.nixosSystem { modules = [ ./cygwin-system.nix ]; }).config.system.cygwin.tarball'
```

When you use `lib.nixosSystem` it'll include your current nixpkgs and put it in the registry as `nixpkgs`, so you can do `nix build nixpkgs#hello`.

> `error: opening file '/var/store-key': No such file or directory`

This is because you're using the cygwin-system.nix as I left it in the branch, which doesn't quite match the one in my example above.  I will remove that setting, but you can remove it locally for now.

> For now I'm just adding packages to the system config and rebuilding but that's somewhat annoying.

Doing this is quite different because you're adding cross-compiled packages.  It should generally be a lot faster, but you may find different packages work in cross vs. native.

edit:  I'll add some building instructions  to the top comment
