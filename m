From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pomerium: 0.30.5 -> 0.32.4
Date: Fri, 03 Apr 2026 11:09:00 +0000
Message-ID: <505750.r4055300973@nixpkgs.nixlore.dev>
In-Reply-To: <505750@nixpkgs.nixlore.dev>
References: <505750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505750#pullrequestreview-4055300973
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update works well from my testing with e18f5fd91614f68e552240204ce25a9b4acd93a3 cherry-picked on top of the changes. Since we are not relying on yarn anymore we could refactor the ui package to use `buildNpmPackage` to reduce the amount of boilerplate and make it more easy to read.

```nix
  ui = buildNpmPackage {
    pname = "pomerium-ui";
    inherit version;
    src = "${src}/ui";

    npmDepsHash = "sha256-2fzINp3LBPHPJlzJnUggPWUZHrjuX9TYPD2XvioonSw=";

    installPhase = ''
      runHook preInstall
      cp -R dist $out
      runHook postInstall
    '';
  };
```
