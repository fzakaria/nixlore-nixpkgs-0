From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_h2o:_2.3.0-rolling-2026-02-28_=E2=86=92_2.3.0-r?= =?utf-8?q?olling-2026-04-15?=
Date: Thu, 09 Apr 2026 23:20:59 +0000
Message-ID: <505671.r4086079750@nixpkgs.nixlore.dev>
In-Reply-To: <505671@nixpkgs.nixlore.dev>
References: <505671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505671#pullrequestreview-4086079750
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The commits should be squashed. Otherwise mostly LGTM. The script `h2olog` seems to not be wrapped with the Perl dependencies correctly. It will fail because of the missing JSON module. `Can't locate JSON.pm in @INC (you may need to install the JSON module...` 

Something similar to this is probably going to fix it.
```nix
nativeBuildInputs = [
  perlPackages.JSON
  ...
];

wrapProgram "$out/bin/h2olog" \
  --set "PERL5LIB" "$PERL5LIB"
```
