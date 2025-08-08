From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/0]_gemini-cli:_0.1.14_=E2=80=94>_0.1.17?=
Date: Fri, 08 Aug 2025 13:22:10 +0000
Message-ID: <431966.c3167893436@nixpkgs.nixlore.dev>
In-Reply-To: <431966@nixpkgs.nixlore.dev>
References: <431966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431966#issuecomment-3167893436
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a general principle, every abstraction introduces a certain "cost" in terms of maintainability and readability. It's better to consider if a more direct, "bare-bones" implementation would be "good enough" before adding layers of abstraction.

```nix
  upstreamSrc = fetchFromGitHub {
    owner = "google-gemini";
    repo = "gemini-cli";
    tag = "v0.1.17";
    hash = "sha256-4PnyJKAiRksiGac6/ibZ/DhFhCFsFn+hjEPqml2XVfk=";
  };

  patchedSrc = stdenvNoCC.mkDerivation {
    name = "gemini-cli-src-patched";
    src = upstreamSrc;
    phases = [ "unpackPhase" "installPhase" ];
    installPhase = ''
      mkdir -p $out
      cp -r . $out/
      cp ${./package-lock.json} $out/package-lock.json
    '';
  };
```

So, the goal here is to add the `package-lock.json` to `$out`. Instead of creating a whole new drv to do this, we could just incorporate this logic into the existing `installPhase` of the main drv _(by just adding `cp ${./package-lock.json} $out/package-lock.json` to `installPhase`)_

This is much simpler and has less "noise"
