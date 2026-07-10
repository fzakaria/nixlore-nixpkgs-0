From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot-mono: remove runtime dependency on .NET SDK
Date: Fri, 10 Jul 2026 15:59:09 +0000
Message-ID: <539798.c4937148508@nixpkgs.nixlore.dev>
In-Reply-To: <539798@nixpkgs.nixlore.dev>
References: <539798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539798#issuecomment-4937148508
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The code changes in this PR are minor. It only removes some functionality without adding anything new. So it shouldn't break anything.

It's definitely a breaking change, as discussed.  I'm not necessarily against that, but we should be clear about it and possibly document it.

> So your have to rebuild the system just to switch to another SDK version? Or what did you mean?

That all depends on how you use nix.  You could also multiple instances of godot in parallel with different SDKs without rebuilding the system.

> NixOS supports installing multiple .NET SDKs at once, visible from a single dotnet CLI. And Godot Mono is a user of that CLI.

How does this work?  Does it expect the project to have a global.json with the SDK version, or is it configured in godot somehow?

> If you really want it to be configurable in Nix, I see only one solution: add the ability to optionally specify the .NET SDK versions that Godot Mono sees. Any if you don't specify them – Godot will see all the globally installed ones. But this can be added in another PR, and I'm not even sure if this is actually needed at all.

IMO this would be a good way to avoid the breaking change and keep the flexibility.

e.g. `godot-mono`, `godot-mono.override { dotnet-sdk = dotnet_sdk_10; }`, `godot-mono.override { dotnet-sdk = null; }`

We'd set this up so that only the wrapper changes, i.e. the underlying godot is still built with sdk 8.
