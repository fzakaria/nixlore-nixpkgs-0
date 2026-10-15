From: "tbaldwin-dev" <tbaldwin-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ilspycmd: 9.1 -> 11.1
Date: Thu, 15 Oct 2026 02:35:18 +0000
Message-ID: <566467.rc4278435502@nixpkgs.nixlore.dev>
In-Reply-To: <566467.patch.b9ba0e1202a6@nixpkgs.nixlore.dev>
References: <566467@nixpkgs.nixlore.dev> <566467.patch.b9ba0e1202a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566467#discussion_r4278435502
X-GitHub-Login: tbaldwin-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/il/ilspycmd/package.nix b/pkgs/by-name/il/ilspycmd/package.nix
> @@ -30,10 +31,14 @@ buildDotnetModule (finalAttrs: {
>    # bash: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
>    env.LOCALE_ARCHIVE = lib.optionalString stdenvNoCC.hostPlatform.isLinux "${glibcLocales}/lib/locale/locale-archive";
>  
> -  dotnet-sdk = dotnetCorePackages.sdk_8_0;
> +  dotnet-sdk = dotnetCorePackages.sdk_11_0;
> +  dotnet-runtime = dotnetCorePackages.runtime_10_0;

Just to confirm, this is because of upstream's weird unit test requirements right? Normally, I would expect the sdk and runtime to match. If that is the intention, you should enable tests with `doCheck = true`. The following code is required to make them work:

```nix
  testProjectFile = "ICSharpCode.ILSpyCmd.Tests/ICSharpCode.ILSpyCmd.Tests.csproj";
   
  # https://github.com/NixOS/nixpkgs/issues/574244
  # The current dotnetCheckPhase does not support Microsoft.Testing.Platform tests
  # The following flags get passed through to the test binary and cause it to error
  # Remove them for now until the hook is updated to add support.
  postBuild = ''
    eval "$(declare -f dotnetCheckPhase | sed \
        -e 's|--logger "console;verbosity=normal"||' \
        -e 's|-maxcpucount:"\$maxCpuFlag"||')"
  '';

  doCheck = true;
```
