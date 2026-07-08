From: "Nikitf777" <Nikitf777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: godot-mono: Godot Mono relies on hardcoded versions of the .NET SDK
Date: Wed, 08 Jul 2026 23:52:31 +0000
Message-ID: <539753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539753
X-GitHub-Login: Nikitf777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Currently the godot-mono package makes Godot depend on the .NET SDK, and its version is hardcoded to either 8.0 or 9.0. This is wrong from two sides:
1. Godot Mono doesn't require .NET SDK to work. It only **supports** .NET and uses it (or tries to use) when it's needed. But everything that isn't related to .NET can work without .NET SDK installed at all.
2. Godot supports using different .NET SDK versions, including the most latest ones, like .NET 10.0 or .NET 11.0. it can detect them automatically and chooses the right one depending on the .NET project configuration (actually, it probably just lets the `dotnet` CLI to do this as it can handle this automatically). But with the current setup, Godot can only use one of the two predefined .NET versions (8.0 or 9.0). So not only you have to rebuild your system just to get access to another .NET version, you also don't really have a lot of versions to choose from, which is a pain because a lot of projects already use (or want to use) .NET 10.0 or higher.
I tried removing these lines of code and it worked as expected: Godot was using the global `dotnet` executable and my .NET SDK 10.0. I was able to successfully build and launch a complex project that requires .NET 10.0 (https://github.com/MattParkerDev/SharpIDE):
https://github.com/NixOS/nixpkgs/blob/9575138579ba0ba559091814116890eaffa32d46/pkgs/development/tools/godot/common.nix#L851-L852
The full change is available in my fork: https://github.com/Nikitf777/nixpkgs/commit/75f18644bf49b9236dcd18e4116843c2f40b7515

### Notify maintainers

@corngood @shiryel


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/539753
