From: "Sewer56" <Sewer56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: add FHS support
Date: Tue, 05 Aug 2025 11:48:58 +0000
Message-ID: <431116.c3154885569@nixpkgs.nixlore.dev>
In-Reply-To: <431116@nixpkgs.nixlore.dev>
References: <431116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431116#issuecomment-3154885569
X-GitHub-Login: Sewer56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, that's a given.

Everyone's going to have different takes and requirements. Still trying to figure things out here myself ahahaha.
I figured I'd add it as a convenience thing to match vscode, more than anything else.
I also feel like it would be a bit more convenient and beginner friendly; if the option was there.

(Just to even specify any set of FHS packages at all, even manually with `fhsWithPackages`.)

There's a few things that come to mind from my perspective:

- Sometimes I still need to debug Windows code, on Windows.
    - Which means declarative IDE config/plugins etc. go out the window in favour of built in sync.
    - No nix build for plugins also means minimal FHS environment for the occasional plugin is required.

- Not every project has a `shell.nix` / `flake.nix` / `devenv.nix` / etc.
    - Ideally you want to 'open any project and it works'.
    - Most projects wouldn't be your own; i.e. wouldn't have a devShell ready to use out the box.

- Simply launching the program via its `.desktop` file is convenient.
    - e.g. Application Launcher, Protocol Handler.`
    - As opposed to writing scripts for starting temporary shells, then manually making shortcuts etc. for these.

- Don't want to spam `nix-ld` for systemwide changes, want to localise per program.

----

From the other point of view, I'd also be interested in beginner friendliness.
Not strictly saying 'this is the way to do things', but rather giving people the tools to transition to doing things the proper way.
To quickly try and experiment, so you can gradually transition to doing it right with shells.

Suppose you want to compile/run a project of yours shortly after moving to NixOS.
If the project uses a GUI toolkit or some other native external dependency, you're going to be in for a hard time in most languages. Be it Rust (i.e. RustRover) e.g. with popular `bevy` lib, or managed languages without native binaries to easily patch like .NET (Rider) or Java (IntelliJ).

Wiki and co are not very good at helping you out right now, *many don't even mention FHS or have any sort of guidance around this.*

So to start working with your program, the learning curve is somewhat rough:

- Setup toolchain e.g. [Rust](https://wiki.nixos.org/wiki/Rust) [.NET](https://wiki.nixos.org/wiki/DotNET) with 1 of many, many possible choices, preferred one sometimes unclear.
- Install an IDE.
- Get your IDE to recognise the toolchain (requires manual steps for some languages)
- Build your program, runtime failure.
    - Bonus points for things like `dotnet run` which just silently exit without a message.
    - Also some IDE plugins don't work.
- A lot of google searching to find out why.
- So you need a FHS env, or a custom build script, you learn.
- Okay, have to make a `flake.nix` / `shell.nix` / `devenv.nix` / `devShell` (etc.) for that. (ignore `nix-ld` for now)
- Make a `flake.nix` with a devshell (a lot of boilerplate, and cognitive overload once cross compilation etc. are involved).
    - Resources are scarce, best resource on learning this well is [probably this long 2 year old blog post](https://fasterthanli.me/series/building-a-rust-service-with-nix/part-10). *That's a lot of learning.*
- Get IDE to recognise SDK installed via devshell (sometimes, depends on language)
- Now if you're unlucky, you may still be missing libraries.
- So you stumble upon [nix-index-database](https://github.com/nix-community/nix-index-database), and manually start hunting for libraries needed.
- Now, I have a dev shell, so I need to start my IDE from the dev shell. That's a terminal eating my screen space.

And sure, from there, the user will likely learn about `.envrc` (direnv). Have to set that up for their IDE and OS. Make a separate startup wrapper or set up `nix-ld` just to fix IDE plugins. Add `.desktop` entry for that wrapper (if necessary). etc.

Thing is. That is a lot of overhead, just to get started.
That's many hours of debugging and learning, to do what is trivial elsewhere. (Not everyone has this time)
So I figured, well, if we can provide a shortcut to a working environment, so people can ease themselves into writing devshells at their own pace, then the feature is rather valuable.

I suppose, it's really all about making the world a better place for those who come after me 😅

---

As for the deps, these are simply the minimal set required to:
- Run GUI Programs (X11)
- Run an Embedded Webview (used by some IDE extensions)
    - Though this may not be strictly required as much as it is in VSCode,

Not anything super framework or language specific, just the core, base desktop stuff which the program itself would require as dependencies anyway (so no disk space/size increase).

Avalonia and (Rust w/ imgui) are just what I have tested with to validate for the time being.
