From: "shadr" <shadr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blender: crashes when using GPU rendering with HIP
Date: Wed, 01 Jul 2026 12:43:11 +0000
Message-ID: <530702.c4854958980@nixpkgs.nixlore.dev>
In-Reply-To: <530702@nixpkgs.nixlore.dev>
References: <530702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530702#issuecomment-4854958980
X-GitHub-Login: shadr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Until upstream fixes blender package, it can be wrapped using `symlinkJoin`:

```nix
(pkgs.symlinkJoin {
  name = "blender-wrapped";
  paths = [
    (pkgs.blender.override {
      waylandSupport = true;
    })
  ];
  buildInputs = [ pkgs.makeWrapper ];
  postBuild = ''
    wrapProgram $out/bin/blender \
      --set LD_PRELOAD "${pkgs.rocmPackages.rocm-comgr}/lib/libamd_comgr.so.3" \
  '';
})
```
This should prevent the crash even when blender is launched from an app launcher, and avoids requiring it to be launched from a cli.
