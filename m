From: "blurrq" <blurrq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flake-based nix build error in python3.12-doc blocks build even with --keep-going
Date: Wed, 17 Jun 2026 17:26:22 +0000
Message-ID: <529084.c4733402864@nixpkgs.nixlore.dev>
In-Reply-To: <529084@nixpkgs.nixlore.dev>
References: <529084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529084#issuecomment-4733402864
X-GitHub-Login: blurrq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `nix build`
>
> But that output is not from `nix build`, is it? It’s from nix-output-monitor. Try with actual `nix build`, nix-output-monitor has some bugs with how it handles failures in some cases.
>
> > My issue is that other packages have not been built for 14 hours after this one failed. I have the --keep-going flag, which means other builds must proceed after a failure, and this worked this way before.
>
> This does not appear to be a Nixpkgs bug, `nix` is not Nixpkgs, and `nom` certainly is not either.

repeat this again, for now on 26.05, with nom it again stuck after error, at pure nix build it download all packages after error, but build still failed when downloads ended.

https://github.com/user-attachments/assets/44570322-c22d-471f-8c17-a1b5aa7cc2cf
```
>   $ nix build /etc/nixos/#nixosConfigurations.nixosHome.config.system.build.toplevel --no-link --keep-going
error: Cannot build '/nix/store/i99b9ai081igykh4wwjr464258nl95k1-python3.12-3.12.13-doc.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/3gwj8amzqnkxzd6r11890822ii9hlb5w-python3.12-3.12.13-doc
       Last 25 log lines:
       >         ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >                              node, match_titles)
       >                              ^^^^^^^^^^^^^^^^^^^
       >       File "/nix/store/s1fya244ggpq1jhy8cx4ybk2favrn521-python3.13-docutils-0.22.4/lib/python3.13/site-packages/docutils/parsers/rst/states.py", line 215, in run
       >         results = StateMachineWS.run(self, input_lines, input_offset)
       >       File "/nix/store/s1fya244ggpq1jhy8cx4ybk2favrn521-python3.13-docutils-0.22.4/lib/python3.13/site-packages/docutils/statemachine.py", line 234, in run
       >         context, next_state, result = self.check_line(
       >                                       ~~~~~~~~~~~~~~~^
       >             context, state, transitions)
       >             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >       File "/nix/store/s1fya244ggpq1jhy8cx4ybk2favrn521-python3.13-docutils-0.22.4/lib/python3.13/site-packages/docutils/statemachine.py", line 446, in check_line
       >         return method(match, context, next_state)
       >       File "/nix/store/s1fya244ggpq1jhy8cx4ybk2favrn521-python3.13-docutils-0.22.4/lib/python3.13/site-packages/docutils/parsers/rst/states.py", line 1409, in enumerator
       >         format, sequence, text, ordinal = self.parse_enumerator(match)
       >                                           ~~~~~~~~~~~~~~~~~~~~~^^^^^^^
       >       File "/nix/store/s1fya244ggpq1jhy8cx4ybk2favrn521-python3.13-docutils-0.22.4/lib/python3.13/site-packages/docutils/parsers/rst/states.py", line 1494, in parse_enumerator
       >         ordinal = int(self.enum.converters[sequence](text))
       >     TypeError: int() argument must be a string, a bytes-like object or a real number, not 'NoneType'
       >
       >
       > The full traceback has been saved in:
       > /build/sphinx-err-hrzytiyf.log
       >
       > To report this error to the developers, please open an issue at <https://github.com/sphinx-doc/sphinx/issues/>. Thanks!
       > Please also report this if it was a user error, so that a better error message can be provided next time.
       For full logs, run:
         nix log /nix/store/i99b9ai081igykh4wwjr464258nl95k1-python3.12-3.12.13-doc.drv
error: Cannot build '/nix/store/h86jnavc77vwhrsh8dz3zxy860hyqinw-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/2grxfrr0jranr3mzfzqzpl3j44kmi071-system-path
error: Build failed due to failed dependency
error: Cannot build '/nix/store/drr1g9nrjmk8i2li1dshpnqsk4w9yx41-X-Restart-Triggers-polkit.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/hi55p2ynfxj185n0km0r98zz3fsnfy95-X-Restart-Triggers-polkit
error: Cannot build '/nix/store/19bvgb9z1laxc509a9dk28576pmgmwky-dbus-1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/0z8x0zgn92wnyk5dld1ws6ha78n4mw4a-dbus-1
error: Cannot build '/nix/store/s4azzmvh499p5g0kpp9zv5gf1vjfkp01-unit-accounts-daemon.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/vp09x9qm1r3rljbif20wqkxmpddip0cv-unit-accounts-daemon.service
error: Build failed due to failed dependency
error: Build failed due to failed dependency
error: Build failed due to failed dependency
error: Cannot build '/nix/store/8qf1vg98gi5vm3j3a82hz4z6zdigcs7z-X-Restart-Triggers-dbus-broker.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/i6hbal2brky6y06wn0sz35cg3wmh02dg-X-Restart-Triggers-dbus-broker
error: Cannot build '/nix/store/292zbn98xb65ckmq2k7zgsn0y17f1pyq-unit-polkit.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/qkha6260sbbha72c5bz9xi83mm5x6hmw-unit-polkit.service
error: Build failed due to failed dependency
error: Build failed due to failed dependency
error: Cannot build '/nix/store/a1mpy4wzxkk2h55jrgdc7x670xpfg1sz-unit-dbus-broker.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/bn6fpdgry9xj0b3f4marl832wpx93s3m-unit-dbus-broker.service
error: Cannot build '/nix/store/laaqp42wxg2r5dwr42p7vmwy6lfl82k5-unit-dbus-broker.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/w9ibfaqygk22hsbff0w3hby7s8v0lmfs-unit-dbus-broker.service
error: Build failed due to failed dependency
error: Build failed due to failed dependency
error: Cannot build '/nix/store/z59ql7sawr1xxsdgyzc09zf4p0s02abn-system-units.drv'.
       Reason: 3 dependencies failed.
       Output paths:
         /nix/store/8mr0kcjqw5b86m466drnl8sw7hfiklnj-system-units
error: Cannot build '/nix/store/ll9jcnr9c1m542p99s7nwr23f6hs6qcm-user-units.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/wirkas24gx3q067b4f4fl353rpz594ck-user-units
error: Build failed due to failed dependency
error: Build failed due to failed dependency
error: Cannot build '/nix/store/mxjk21axqh1ijg02ja0886zc2ss0c6df-etc.drv'.
       Reason: 4 dependencies failed.
       Output paths:
         /nix/store/2f7yyz6rz8nhbysz4hwm01gy92ssc4hs-etc
error: Build failed due to failed dependency
error: Cannot build '/nix/store/qf2bmk9cn7yqnb3hd64c3a8x9gfi3bk5-activate.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/9i0inj44cnkv4j1fw3qgg14adkm4hk55-activate
error: Build failed due to failed dependency
error: Cannot build '/nix/store/8x5famvb14pmcsx0y3ahspy68p4wchi8-nixos-system-nixosHome-26.05.20260603.6b31628.drv'.
       Reason: 3 dependencies failed.
       Output paths:
         /nix/store/14p388j2nj1akqfdcy3ib5r06gq1g4hg-nixos-system-nixosHome-26.05.20260603.6b31628
error: Build failed due to failed dependency
```
nix build /etc/nixos/#nixosConfigurations.nixosHome.config.system.build.toplevel --no-link --keep-going --log-format internal-json 2>&1 --verbose

[json-format.log](https://github.com/user-attachments/files/29059759/json-format.log)

after this i repeat build without broken packages and everything builded

https://github.com/user-attachments/assets/27961782-cbdc-44f4-be3b-ef2b7cc7aec7

https://github.com/user-attachments/assets/cca8ab00-b210-4d32-ae6c-b1c6795ecf71

about
> This does not appear to be a Nixpkgs bug, nix is not Nixpkgs, and nom certainly is not either.

Sorry for this, i don't know where open this issue
