From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roslyn-ls: 5.3.0-2.25603.1 -> 5.3.0-2.25604.5
Date: Thu, 18 Dec 2025 19:13:18 +0000
Message-ID: <471327.rc2632337039@nixpkgs.nixlore.dev>
In-Reply-To: <471327.rc2631198706@nixpkgs.nixlore.dev>
References: <471327@nixpkgs.nixlore.dev> <471327.rc2631198706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471327#discussion_r2632337039
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roslyn-ls/package.nix b/pkgs/by-name/ro/roslyn-ls/package.nix
> @@ -151,7 +133,6 @@ buildDotnetModule (finalAttrs: rec {
>        in
>        {
>          # Make sure we can run with any supported SDK version, as well as without
> -        with-net9-sdk = with-sdk dotnetCorePackages.sdk_9_0;

Ok, so here's the story:
- publish step generates `Microsoft.CodeAnalysis.LanguageServer` (executable) and `Microsoft.CodeAnalysis.LanguageServer.dll` files
- The executable one is just a binary that searches for dotnet in env, and uses it to launch the dll
- In our case, this is bad behavior. Why? Because that means if someone has dotnet 9 in a project, then they won't be able to run this executable, because internally it will try to do `dotnet Microsoft.CodeAnalysis.LanguageServer.dll` and this will fail because this DLL is built for net10 from now on
  - This behavior is caused by the fact that the wrapper created by `useDotenvFromEnv=true` executes the binary `Microsoft.CodeAnalysis.LanguageServer` which, as said, searches for net10 only. But the wrapper sets DOTNET_ROOT to the externally provided dotnet (net9 in their example).
- A potential solution to this is to disable `useDotenvFromEnv`, which will create a wrapper that forces net10 on runtime, but in our case, this is bad behavior. Why? Because while roslyn-ls will launch properly, it won't see dotnet 9 from user's env and basic LSP functionality like go to definition etc. won't work. In the project I tested this on, we use global.json to force a specific dotnet 9 version. Looks like roslyn-ls requires access to the proper projects' SDK at runtime, so we have to use `useDotenvFromEnv`.

So what is the solution:
- Disable building the binary since it's useless here. `UseAppHost=false` achieves that (`useAppHost = false` nix attribute is not enough)
  - As a bonus, this removes the weird, platform-specific App.Host dependencies from deps.json.
- then I create a fake, empty executable file in postInstall, just so that preFixup picks it up, and creates a proper wrapper script in `bin` for me
- after that, I substitute my fake binary in the wrapper script with a direct DLL launch that bypasses DOTNET_ROOT and uses the exact `dotnet-runtime` as specified in the derivation, so I get something like this:
```
exec "/nix/store/vbc1g9mrj6jwrkbkk930qxh3s2sqnbn4-dotnet-runtime-wrapped-10.0.1/bin/dotnet" "/nix/store/n0phs823n3cw90axrqqdr2mc95pvla1a-roslyn-ls-5.3.0-2.25604.5/lib/roslyn-ls/Microsoft.CodeAnalysis.LanguageServer.dll"  "$@"
```
instead of (in the old approach):
```
exec "/nix/store/n0phs823n3cw90axrqqdr2mc95pvla1a-roslyn-ls-5.3.0-2.25604.5/lib/roslyn-ls/Microsoft.CodeAnalysis.LanguageServer"  "$@"
```

Tested this and it works. Not sure if there's a better way. The wrapper used by buildDotnetModule wraps only executable files in `lib` and has no option to force a specific `dotnet` for the runtime, even when `DOTNET_ROOT` is set.

What I would need is a wrapper that wraps a DLL instead, and uses `dotnet-runtime` from the derivation to launch this DLL, but also respects user-provided dotnet and sets `DOTNET_ROOT` properly, which sounds very specific, and not sure if it's needed by any other package here.
