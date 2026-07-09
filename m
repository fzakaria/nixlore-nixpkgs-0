From: "Nikitf777" <Nikitf777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot-mono: remove runtime dependency on .NET SDK
Date: Thu, 09 Jul 2026 23:16:10 +0000
Message-ID: <539798.c4930391736@nixpkgs.nixlore.dev>
In-Reply-To: <539798@nixpkgs.nixlore.dev>
References: <539798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539798#issuecomment-4930391736
X-GitHub-Login: Nikitf777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Again, Godot Mono was designed to be able to work without .NET SDK installed. You just won't have access to the C# and exporting functionality.
Imagine if something like the `cmake` package was only able to work with the compiler or compilers that you explicitly specify in your NixOS configuration. Or if VSCode worked in a similar way.
NixOS supports installing multiple .NET SDKs at once, visible from a single `dotnet` CLI. And Godot Mono is a user of that CLI. 
If you really want it to be configurable in Nix, I see only one solution: add the ability to optionally specify the .NET SDK versions that Godot Mono sees. Any if you don't specify them – Godot will see all the globally installed ones. But this can be added in another PR, and I'm not even sure if this is actually needed at all.
