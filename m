From: "iniw" <iniw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui: 8.12.40 -> 8.12.42
Date: Sun, 25 Oct 2026 21:10:41 +0000
Message-ID: <576689.c6403331077@nixpkgs.nixlore.dev>
In-Reply-To: <576689@nixpkgs.nixlore.dev>
References: <576689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576689#issuecomment-6403331077
X-GitHub-Login: iniw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this update, 1Password crashes with SIGTRAP at launch on NixOS (x86_64-linux).

The cause is `share/1password/chrome_crashpad_handler`. The package sets the interpreter and RPATH for `1password`, `1Password-BrowserSupport`, `1Password-LastPass-Exporter`, `op-ssh-sign` and the `.so` files, but not for the handler, so the handler fails to start with `libglib-2.0.so.0: cannot open shared object file`. 8.12.40 has the same unpatched handler but doesn't start it at launch. 8.12.42 starts it right after launch, and the app aborts when it fails.

As a temporary fix, I patch the handler the same way as the main binary:

```nix
programs._1password-gui.package = pkgs._1password-gui.overrideAttrs (old: {
  postFixup = (old.postFixup or "") + ''
    patchelf \
      --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
      --set-rpath "$(patchelf --print-rpath $out/share/1password/1password)" \
      $out/share/1password/chrome_crashpad_handler
  '';
});
```

With this, 8.12.42 starts normally. The proper fix is probably to add `chrome_crashpad_handler` to the two `patchelf` lines in `linux.nix`.
