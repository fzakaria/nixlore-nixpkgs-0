From: "Zorgosto" <Zorgosto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuxedo-drivers: 4.20.1 -> 4.25.0
Date: Sun, 25 Oct 2026 18:55:11 +0000
Message-ID: <577948.c6401766211@nixpkgs.nixlore.dev>
In-Reply-To: <577948@nixpkgs.nixlore.dev>
References: <577948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577948#issuecomment-6401766211
X-GitHub-Login: Zorgosto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch, I made a mistake committing and removed the whitespace.
This was the original patch I tested with the tab included at the end (which also builds):

```
diff --git a/Makefile b/Makefile
--- a/Makefile
+++ b/Makefile
@@ -21,12 +21,11 @@
 KDIR := /lib/modules/$(shell uname -r)/build

 all:
-	make -C $(KDIR) M=$(PWD) $(MAKEFLAGS) modules
+	$(MAKE) -C $(KDIR) M=$(PWD) modules

 install: all
-	make -C $(KDIR) M=$(PWD) $(MAKEFLAGS) modules_install
-	cp -r usr /
+	$(MAKE) -C $(KDIR) M=$(PWD) modules_install

 clean:
-	make -C $(KDIR) M=$(PWD) $(MAKEFLAGS) clean
+	$(MAKE) -C $(KDIR) M=$(PWD) clean
 	rm -rf build/
 ```

I can add your version which has the correct line number.

Also: Originally I fixed the drivers with this override in my configuration if anyone is intersted in a fix before merge:

```
boot.kernelPackages = pkgs.linuxPackages_latest.extend (
      kernelFinal: kernelPrev: {
        tuxedo-drivers = kernelPrev.tuxedo-drivers.overrideAttrs (_old: {
          version = "4.25.0";

          src = pkgs.fetchFromGitLab {
            group = "tuxedocomputers";
            owner = "development/packages";
            repo = "tuxedo-drivers";
            rev = "v4.25.0";
            hash = "sha256-AER+JPl3lem1OFV51VdOZAnr3Uy1BFSpEJNrE+shYis=";
          };

          postInstall = ''
          substituteInPlace files/usr/lib/udev/rules.d/* \
            --replace-quiet "/bin/bash" "${pkgs.lib.getExe pkgs.bash}" \
            --replace-quiet "/bin/sh" "${pkgs.lib.getExe pkgs.bash}"

          install -Dm0644 \
            -t "$out/etc/udev/rules.d" \
            files/usr/lib/udev/rules.d/*
        '';
        });
      }
    );
```
