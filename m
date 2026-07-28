From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.{natto-py,openepub,subtitle-parser}: init; lute3: init at 3.10.1
Date: Tue, 28 Jul 2026 19:16:31 +0000
Message-ID: <504804.rc3668509897@nixpkgs.nixlore.dev>
In-Reply-To: <504804.rc3007295072@nixpkgs.nixlore.dev>
References: <504804@nixpkgs.nixlore.dev> <504804.rc3007295072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504804#discussion_r3668509897
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lute3/package.nix b/pkgs/by-name/lu/lute3/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +  fetchFromGitHub,
> +  fetchPypi,
> +  japaneseSupport ? true,
> +  mecab,
> +}:
> +let
> +  version = "3.10.1";
> +  python = python3.override {

Removed instead of converted. It turned out neither pin was actually needed: lute3 only calls `PlatformDirs()` and `waitress.serve()`, both unchanged in platformdirs 4 and waitress 3. So the whole `python3.override`/`packageOverrides` block is gone and the package now just takes `python3Packages` and relaxes the two upper bounds:

```nix
pythonRelaxDeps = [
  "platformdirs"
  "waitress"
];
```

Full test suite (502 tests) passes against platformdirs 4.10.0 and waitress 3.0.2.
