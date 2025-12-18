From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hp-unified-linux-driver: init at 1.00.39.12_00.15
Date: Thu, 18 Dec 2025 17:06:13 +0000
Message-ID: <468537.rc2631877909@nixpkgs.nixlore.dev>
In-Reply-To: <468537.patch.9ad97e2943f6@nixpkgs.nixlore.dev>
References: <468537@nixpkgs.nixlore.dev> <468537.patch.9ad97e2943f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468537#discussion_r2631877909
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hp/hp-unified-linux-driver/package.nix b/pkgs/by-name/hp/hp-unified-linux-driver/package.nix
> @@ -0,0 +1,152 @@
> [...]
> +    install -m755 ${installationPath}/libscmssc.so -D -t $out/lib/
> +    install -m755 ${installationPath}/libsane-smfp.so.1.0.1 -D -t $out/lib/sane/
> +    install -m644 noarch/etc/smfp.conf -D -t $out/etc/sane.d/
> +    cp -r noarch/share/ppd $out/share/
> +
> +    echo "smfp" >> $out/etc/sane.d/dll.d/hp-uld.conf
> +
> +    ln -s $out/share/ppd $out/share/cups/ppd

I tried to test those printers, but I failed to install them via `hardware.ensurePrinters`.  I think `share/cups/ppd` should be `share/cups/model`.

Note: While investigating this, I also found a bug in `patchPpdFilesHook`: It looks for ppd files in `share/ppds` while it should look in `share/ppd` (according to https://en.wikipedia.org/wiki/PostScript_Printer_Description#CUPS ).  Due to that bug, in combination with the misdirected symlink here, `patchPpdFilesHook` currently does not touch a single file in that package.  So changing that symlink will also enable `patchPpdFilesHook` doing its job here.
