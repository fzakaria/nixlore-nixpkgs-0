From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] tectonic{-unwrapped,}: 0.15.0 -> 0.16.9
Date: Sat, 18 Apr 2026 10:01:22 +0000
Message-ID: <509216.r4134103811@nixpkgs.nixlore.dev>
In-Reply-To: <509216@nixpkgs.nixlore.dev>
References: <509216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509216#pullrequestreview-4134103811
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I find the following overlay to work with texpresso, which builds the new target texpresso-xetex and adds some extra dependencies. I have tested with the [testing instructions](https://github.com/let-def/texpresso/blob/main/INSTALL.md#testing-texpresso) as well as my own LaTeX files.

```nix
final: prev:

{
  texpresso = prev.texpresso.overrideAttrs (previousAttrs: {
    src = final.fetchFromGitHub {
      owner = "let-def";
      repo = "texpresso";
      rev = "a7c8050116ce5e61dbc684df127dfe2875bdbd4d";
      hash = "sha256-eGrk8PU3/+f8YRj7eLS8im/EOagLISpuc5LGTHfzwA0=";
    };
    nativeBuildInputs = previousAttrs.nativeBuildInputs ++ [
      final.fontconfig
      final.icu
      final.pkg-config
    ];
    buildFlags = [ "texpresso" "texpresso-xetex" ];
    postInstall = ''
      install -Dm0755 -t "$out/bin/" "build/texpresso-xetex"
    '';
  });
}
```
