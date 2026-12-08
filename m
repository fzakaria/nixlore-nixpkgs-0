From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mathematica: Fetch from URL instead of `requireFile`
Date: Tue, 08 Dec 2026 03:26:56 +0000
Message-ID: <450869.c7504735525@nixpkgs.nixlore.dev>
In-Reply-To: <450869@nixpkgs.nixlore.dev>
References: <450869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450869#issuecomment-7504735525
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Almost forgot I can simply use `runCommand` instead of `fetchurl`...

```nix
let
  version = "15.0.1";
  webdoc = false;
in
runCommand "Wolfram_${version}${lib.optionalString webdoc "_LIN"}.sh" {
  nativeBuildInputs = [ wget cacert gnugrep gnused ];
  outputHashMode = "flat";
  outputHashAlgo = "sha256";
  outputHash = lib.fakeHash;
} ''
  wget --progress=dot:giga "$(
    wget -q 'https://www.wolfram.com/download-center/' -O - \
      | grep 'account.wolfram.com/dl/WolframApp' \
      | grep -F 'version=${version}' \
      | grep 'platform=Linux' \
      | grep ${lib.optionalString (!webdoc) "-v "}'includesDocumentation=false' \
      | sed -E 's/.*href="([^"]+)".*/\1/; s/&amp;/\&/g' \
      | sort -u
  )" -O "$out"
''
```

Using `wget` instead of `curl` for better progress bar. This as `mathematica.src` seems good. I can reproduce the hash in https://github.com/NixOS/nixpkgs/pull/552015#issuecomment-7469111510 (`sha256-bRS+BzC/sH6d6EFz2pP0rAolwgb2Zpzfbxn45mQBb40=` for `Wolfram_15.0.1.sh` and `sha256-zeKLbURDBNYC+SNyrpTWScptBa2OrTkRGsYMB0nCcZU=` for `Wolfram_15.0.1_LIN.sh`). I do not know why they are different from the values currently in nixpkgs, but I cannot reproduce the hashes in nixpkgs anyhow.
