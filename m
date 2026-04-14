From: "aforemny" <aforemny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php: eval error when using `keepDebugInfo`
Date: Tue, 14 Apr 2026 16:55:59 +0000
Message-ID: <509863.c4245699419@nixpkgs.nixlore.dev>
In-Reply-To: <509863@nixpkgs.nixlore.dev>
References: <509863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509863#issuecomment-4245699419
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original stack trace (on e4888ca9dbf41c37fd55075c9f13469d189969a1src) shows

```console
       … from call site
         at /home/aforemny/s/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:89:14:
           88|       # An infinite recursion here can be caused by having the attribute names of expression `e` in `.overrideAttrs(finalAttrs: previousAttrs: e)` depend on `finalAttrs`. Only the attribute values of `e` can depend on `finalAttrs`.
           89|       args = rattrs (args // { inherit finalPackage overrideAttrs; });
             |              ^
           90|       #              ^^^^
```

I have a feeling that is related to the change from `args // f args` to `.overrideAttrs f`, and so my suspicion is that php's `generic` function is too strict in `finalAttrs`? However, I have not yet been able to confirm that suspicion.

@jtojnar Would you happen to have any insight into this? :-)
