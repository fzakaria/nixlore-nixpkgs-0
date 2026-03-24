From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mozc: fix ibus component path
Date: Tue, 24 Mar 2026 04:31:08 +0000
Message-ID: <502923.c4115325905@nixpkgs.nixlore.dev>
In-Reply-To: <502923@nixpkgs.nixlore.dev>
References: <502923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502923#issuecomment-4115325905
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If someone is having this issue, you can apply this overlay as a temporary fix until the PR gets merged.

```nix
final: prev: {
  ibus-engines = prev.ibus-engines // {
    mozc = final.symlinkJoin {
      name = "mozc-patched";
      paths = [ prev.ibus-engines.mozc ];
      postBuild = ''
        mv "$out"/share/ibus/component{s,}
      '';
      meta.isIbusEngine = true;
      inherit (prev.ibus-engines.mozc) src;
    };
    mozc-ut = final.symlinkJoin {
      name = "mozc-patched";
      paths = [ prev.ibus-engines.mozc-ut ];
      postBuild = ''
        mv "$out"/share/ibus/component{s,}
      '';
      meta.isIbusEngine = true;
    };
  };
}
```
