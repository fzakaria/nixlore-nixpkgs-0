From: "zspher" <zspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: corretto25: jspawnhelper missing executable bit
Date: Mon, 19 Oct 2026 05:43:25 +0000
Message-ID: <510605.c6260548387@nixpkgs.nixlore.dev>
In-Reply-To: <510605@nixpkgs.nixlore.dev>
References: <510605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510605#issuecomment-6260548387
X-GitHub-Login: zspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A short hack fix for now (in case anybody needs this)

```
              (pkgs.corretto25.overrideAttrs (old: {
                postFixup = (old.postFixup or "") + ''
                  chmod +x $out/lib/corretto/lib/jspawnhelper
                '';
              }))
```
