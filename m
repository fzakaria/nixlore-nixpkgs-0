From: "zangjiucheng" <zangjiucheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gitui (aarch64-darwin)
Date: Sun, 26 Oct 2025 17:36:38 +0000
Message-ID: <450861.c3448721001@nixpkgs.nixlore.dev>
In-Reply-To: <450861@nixpkgs.nixlore.dev>
References: <450861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450861#issuecomment-3448721001
X-GitHub-Login: zangjiucheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Proposal: Use Prebuilt GitUI Binary for Apple Silicon (aarch64-darwin)

Hi everyone.

I’ve been running into persistent build issues with the current gitui package on macOS (Apple Silicon).
To work around these dependencies and assembler problems, I experimented with using the **official prebuilt GitUI release** instead of building from source.

I have the following overlay that works reliably on my system (Pretty radish code sorry :( ) :

```nix
    (final: prev:
      let
        pname = "gitui";
        version = "0.27.0";
        tarballUrl = "https://github.com/gitui-org/gitui/releases/download/v${version}/gitui-mac.tar.gz";
        sha256 = "0236dnc2ybj32qi7bq6683mgblq21vvjb78byvlavmidfhk94zqn";
      in
      {
        gitui =
          if prev.stdenv.isDarwin && prev.stdenv.hostPlatform.system == "aarch64-darwin"
          then prev.stdenvNoCC.mkDerivation {
            inherit pname version;
            src = prev.fetchurl { url = tarballUrl; inherit sha256; };

            nativeBuildInputs = [ prev.gnutar prev.gzip ];
            unpackPhase = "true";
            installPhase = ''
              mkdir -p $out/bin
              ${prev.gnutar}/bin/tar -xzf $src
              install -m755 gitui $out/bin/gitui
            '';

            meta = with prev.lib; {
              description = "Blazing fast terminal-ui for git written in Rust (binary package for Apple Silicon)";
              homepage    = "https://github.com/gitui-org/gitui";
              license     = licenses.mit;
              platforms   = [ "aarch64-darwin" ];
              maintainers = [ ];
            };
          }
          else prev.gitui;
      }
    )
```

This overlay downloads and installs the official prebuilt binary from the GitUI release page, bypassing the dependency and assembler errors that currently occur on aarch64-darwin.

I have tested this on macOS Version 26.0.1 (25A362) with MacBook M1 Pro.

Would this approach be acceptable within the nixpkgs packaging policy, or are prebuilt fallbacks discouraged in this case? Thank you!
