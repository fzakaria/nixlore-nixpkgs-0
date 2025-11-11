From: "wq9578" <wq9578@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acsccid: fails to recognize smart card reader as library not found: wrong directory path /var/lib/pcsc/drivers
Date: Tue, 11 Nov 2025 01:26:00 +0000
Message-ID: <460107.c3514583363@nixpkgs.nixlore.dev>
In-Reply-To: <460107@nixpkgs.nixlore.dev>
References: <460107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460107#issuecomment-3514583363
X-GitHub-Login: wq9578
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe this is from the different handling of `$out/pcsc/drivers`?

ccid [`package.nix`](https://github.com/NixOS/nixpkgs/blob/14195556d25e404cbbf7628a644d51bcc46be18e/pkgs/by-name/cc/ccid/package.nix#L27-L32):
```
  postPatch = ''
    patchShebangs .
    substituteInPlace meson.build --replace-fail \
      "pcsc_dep.get_variable('usbdropdir')" \
      "'$out/pcsc/drivers'"
  '';
```

acsccid [`package.nix`](https://github.com/NixOS/nixpkgs/blob/14195556d25e404cbbf7628a644d51bcc46be18e/pkgs/by-name/ac/acsccid/package.nix#L46-L48):
```
  configureFlags = [
    "--enable-usbdropdir=${placeholder "out"}/pcsc/drivers"
  ];
```
