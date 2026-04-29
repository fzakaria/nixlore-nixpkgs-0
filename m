From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bruno / bruno-cli: unnecessary dev packages pulled
Date: Wed, 29 Apr 2026 21:49:51 +0000
Message-ID: <514862.c4347794856@nixpkgs.nixlore.dev>
In-Reply-To: <514862@nixpkgs.nixlore.dev>
References: <514862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514862#issuecomment-4347794856
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we tried to fix it for bruno-cli through this overlay, but not sure if this is the right approach.

```
  bruno-cli = prev.bruno-cli.overrideAttrs (old: {
    postInstall = old.postInstall + ''
      rm -f $out/lib/node_modules/usebruno/node_modules/canvas/build/Makefile
      rm -f $out/lib/node_modules/usebruno/node_modules/canvas/build/canvas.target.mk
      rm -f $out/lib/node_modules/usebruno/node_modules/canvas/build/config.gypi
      rm -R -f $out/lib/node_modules/usebruno/node_modules/canvas/build/Release/.deps/
    '';
  });
```
