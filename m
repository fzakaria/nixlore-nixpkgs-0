From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] python3Packages.pydub: don't warn on calls to ffmpeg
Date: Fri, 07 Aug 2026 12:40:22 +0000
Message-ID: <550161.r4882890562@nixpkgs.nixlore.dev>
In-Reply-To: <550161@nixpkgs.nixlore.dev>
References: <550161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550161#pullrequestreview-4882890562
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was planning on testing this with open-webui, but that package has been broken in the meantime:

```
$ NIXPKGS_ALLOW_UNFREE=1 nix-build -A open-webui.tests
...
Running phase: pythonCatchConflictsPhase
Found duplicated packages in closure for dependency 'datasets':
  datasets 3.6.0 (/nix/store/lnl0xfayigrnh32mi8wqj3bc3crspl50-python3.13-datasets-3.6.0)
    dependency chain:
      this derivation: /nix/store/9jypj693cxk60y39s76f2bf8z9gkiwq9-open-webui-0.11.0
      ...depending on: /nix/store/lnl0xfayigrnh32mi8wqj3bc3crspl50-python3.13-datasets-3.6.0
  datasets 4.5.0 (/nix/store/07ibmp2l419p39h1j2r97iy0y961drdx-python3.13-datasets-4.5.0)
    dependency chain:
      this derivation: /nix/store/9jypj693cxk60y39s76f2bf8z9gkiwq9-open-webui-0.11.0
      ...depending on: /nix/store/45rasv2bcyppq8xmwh5p9phlxqnsm1w9-python3.13-colbert-ai-0.2.22
      ...depending on: /nix/store/07ibmp2l419p39h1j2r97iy0y961drdx-python3.13-datasets-4.5.0

Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.
```
