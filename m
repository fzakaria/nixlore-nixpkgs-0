From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/slskd: fails to start after dotnet upgrade 8.0.31 -> 8.0.33
Date: Mon, 16 Nov 2026 03:42:08 +0000
Message-ID: <588861.c6906648123@nixpkgs.nixlore.dev>
In-Reply-To: <588861@nixpkgs.nixlore.dev>
References: <588861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/588861#issuecomment-6906648123
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@coyotoid please try this:
```nix
services.slskd.package = (pkgs.slskd.overrideAttrs (old: {
  postPatch = ''
    substituteInPlace src/slskd/slskd.csproj \
      --replace-fail '</Project>' \
      '<ItemGroup><RuntimeHostConfigurationOption Include="System.Threading.Mutex.UnsafeDefaultMutexScopeGlobal" Value="true"/></ItemGroup></Project>'
  '';
}));
```
If it works I'll push a PR with this patch.
