From: "kaezrr" <kaezrr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qmk_hid, qmk-udev-rules: update versions, add telometto as maintainer
Date: Fri, 25 Sep 2026 11:04:22 +0000
Message-ID: <517243.c5831334453@nixpkgs.nixlore.dev>
In-Reply-To: <517243@nixpkgs.nixlore.dev>
References: <517243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517243#issuecomment-5831334453
X-GitHub-Login: kaezrr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@telometto and @mrdev023, the latest udev package is 0.1.23 now. Also the udev rules package produces a qmk_id binary now and you might need this a post install substitute to replace the qmk_id bin path in the udev-rules to the one actually built by nix. 

```nix 
  postInstall = ''
    substituteInPlace $out/lib/udev/rules.d/50-qmk.rules \
      --replace-fail 'qmk_id %S%p' "$out/lib/udev/qmk_id %S%p"
  '';
```
