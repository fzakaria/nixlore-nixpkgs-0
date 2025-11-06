From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freecad: improve FEM mesher logic
Date: Thu, 06 Nov 2025 22:25:42 +0000
Message-ID: <458943.rc2501055783@nixpkgs.nixlore.dev>
In-Reply-To: <458943.rc2498014577@nixpkgs.nixlore.dev>
References: <458943@nixpkgs.nixlore.dev> <458943.rc2498014577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458943#discussion_r2501055783
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
> @@ -129,20 +157,19 @@ freecad-utils.makeCustomizable (
> [...]
> +      "--set COIN_GL_NO_CURRENT_CONTEXT_CHECK 1"
> +      "--prefix PATH : ${lib.makeBinPath externalTools}"
> +      "--prefix PYTHONPATH : ${python3Packages.makePythonPath pythonCoreDeps}"
> +
> +      # use new python netgen bindings instead of shelling to binary
> +      "--add-flag '--set-config'"
> +      "--add-flag UseLegacyNetgen"
> +      "--add-flag 0"

I deleted the whole freecad user config folder $HOME/.config/FreeCAD before i test this recipe, try meshing with netgen. It complains `The FEM module it built without NETGEN support, Meshing will not work.` which means i am using the legacy netgen interface. So i guess these extra flags did not take effect accroding to `freecad --dump-config`
```
AboutImage=freecadabout
AppDataSkipVendor=true
AppHomePath=/nix/store/6rln6jzm9njx45zs0snbakbm6s5qcgq9-freecad-1.0.2/
AppIcon=freecad
AppTempPath=/tmp/
BinPath=/nix/store/6rln6jzm9njx45zs0snbakbm6s5qcgq9-freecad-1.0.2/bin/
BuildRepositoryURL=Unknown
BuildRevision=Unknown
BuildRevisionDate=Unknown
BuildVersionMajor=1
BuildVersionMinor=0
BuildVersionPoint=2
BuildVersionSuffix=
Console=0
CopyrightInfo=(C) 2001-2025 FreeCAD contributors
FreeCAD is free and open-source software licensed under the terms of LGPL2+ license.


Debug=0
DocPath=/nix/store/6rln6jzm9njx45zs0snbakbm6s5qcgq9-freecad-1.0.2/doc/
ExeName=FreeCAD
ExeVendor=FreeCAD
ExeVersion=1.0.2
LoggingConsole=1
MaintainerUrl=https://www.freecad.org/wiki/Main_Page
OpenFile0='--set-config'
OpenFile1=UseLegacyNetgen
OpenFile2=0
OpenFileCount=3
PythonSearchPath=/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/site-packages:/nix/store/0313p7yprmp2j1mskmhxdh3w5jin9iwb-boost-1.87.0/lib/python3.13/site-packages:/nix/store/6prmlrvp4wndz0s5a0q7m68dd5q29vxv-python3.13-gitpython-3.1.45/lib/python3.13/site-packages:/nix/store/zdw8f271acd7r5gijg6giac8zxcvn0rr-python3.13-ifcopenshell-0.8.0/lib/python3.13/site-packages:/nix/store/s34qqis7vzcqzv7pgjn6vda075k7p8vb-python3.13-matplotlib-3.10.5/lib/python3.13/site-packages:/nix/store/d2j588791zy54md6907ihagibbd0f3xf-netgen-6.2.2505/lib/python3.13/site-packages:/nix/store/g9q74i7wj48g39i9r5zdq4ndxy2dgx4h-python3.13-opencamlib-2023.01.11/lib/python3.13/site-packages:/nix/store/dc7llvnjinzyar5vb78cc89dzcnrp4kw-python3.13-pivy-0.6.10/lib/python3.13/site-packages:/nix/store/m0c02x3ff1z926xmmh6kqvnvm117kbbs-python3.13-ply-3.11/lib/python3.13/site-packages:/nix/store/hy054p9792zipja99wbjik86ysr4dqs4-python3.13-pybind11-3.0.1/lib/python3.13/site-packages:/nix/store/092h74hayjwvckj00q375q7jm9av508s-python3.13-pycollada-0.9.2/lib/python3.13/site-packages:/nix/store/6s9rgqjyizj095hwl841f3mm38ins3pq-pyside6-6.10.0/lib/python3.13/site-packages:/nix/store/wdl35r48737b6qfsqlscmx0wk6nhp9sc-python3.13-pyyaml-6.0.3/lib/python3.13/site-packages:/nix/store/yljhllzbzvn41qvmpdqnag0sln7shxy1-python3.13-scipy-1.16.2/lib/python3.13/site-packages:/nix/store/m1viaspfjp12npj8f2pn299jj278wdzq-shiboken6-6.10.0/lib/python3.13/site-packages:/nix/store/9y9ggy76safixac4f8r3c2dx3szx45nn-vtk-9.5.2/lib/python3.13/site-packages:/nix/store/6ap211dg7z2nf432chfzl8df7863f1s2-python3.13-ddt-1.7.2/lib/python3.13/site-packages:/nix/store/03nd16p46h58ymlspav1v21dgkqicpjq-python3.13-gitdb-4.0.12/lib/python3.13/site-packages:/nix/store/hkfsmbmg8f43kbkh14r6rgqlrac4igxm-python3.13-smmap-6.0.0/lib/python3.13/site-packages:/nix/store/w4ymh74b2b5f1794rsnwa98zzaj4qhmj-python3.13-isodate-0.7.2/lib/python3.13/site-packages:/nix/store/hc273zyqaf92n17svf3ayxjd008vcf4b-python3.13-lark-1.2.2/lib/python3.13/site-packages:/nix/store/az273vz07wf83471zl7as1ff56ab71i9-python3.13-numpy-2.3.3/lib/python3.13/site-packages:/nix/store/04ii6g2iaaj5b1dwh553619l4zhjy2kk-python3.13-python-dateutil-2.9.0.post0/lib/python3.13/site-packages:/nix/store/778bxjrz2x7mxwgkf15jf59xl1imm527-python3.13-shapely-2.1.1/lib/python3.13/site-packages:/nix/store/7lagvix8y98xrdj17qz5wllxnksbfh0s-python3.13-typing-extensions-4.15.0/lib/python3.13/site-packages:/nix/store/wshyqln377p1gh8jd1l3vlkh4v666xcr-python3.13-regex-2025.7.34/lib/python3.13/site-packages:/nix/store/86pbg037z3yxgy5akfy20gc8lfh9qq06-python3.13-six-1.17.0/lib/python3.13/site-packages:/nix/store/si5fiigr8qrr88w4rvgcy1b8f01sykkm-python3.13-contourpy-1.3.3/lib/python3.13/site-packages:/nix/store/c0v79p45ryv5bgx8pq2wamkjm33jnsdc-python3.13-cycler-0.12.1/lib/python3.13/site-packages:/nix/store/bm3rk2wxxjnahaq7jzjar9knb825rbfr-python3.13-fonttools-4.59.0/lib/python3.13/site-packages:/nix/store/609d08xrhawn0h25a25lkxn2happ835c-python3.13-kiwisolver-1.4.8/lib/python3.13/site-packages:/nix/store/jzd6ck8d8sp9jzqkdb85f1s3dh7s92sx-python3.13-packaging-25.0/lib/python3.13/site-packages:/nix/store/xc9k2yjzrlbqlkxcay16l6k187sing9j-python3.13-pillow-11.3.0/lib/python3.13/site-packages:/nix/store/ar3gsm0lv511a5gisrn9i7pfbnfv2y03-python3.13-pyparsing-3.2.3/lib/python3.13/site-packages:/nix/store/1w2gwjzcy9cgx68k3krbhjs9i5fiw9mi-python3.13-tkinter-3.13.8/lib/python3.13/site-packages:/nix/store/18x19z4vanlz716n37dlri02cqj5iz5h-python3.13-mpi4py-4.1.1/lib/python3.13/site-packages:/nix/store/b2a1grw7kzg2zyv6l2xis2a4hcghd2bg-openmpi-5.0.9-dev/lib/python3.13/site-packages:/nix/store/2r3szj5qvkshk1d7ggim7ijwilzz91c1-python3.13-vtk-9.5.2/lib/python3.13/site-packages:/nix/store/sk8sbaz6d9yrghz2cg7d2jar8izkvkbq-python3.13-wslink-2.5.0/lib/python3.13/site-packages:/nix/store/akpy0d8xcjshq7b1r0hfr285k8sa59d9-python3.13-aiohttp-3.12.15/lib/python3.13/site-packages:/nix/store/xslyvs47414gvc148zl3w8dg2pm33vwa-python3.13-msgpack-1.1.1/lib/python3.13/site-packages:/nix/store/m5kck45bwpl47p8vf5g6lly8hwhfdn2v-python3.13-aiohappyeyeballs-2.6.1/lib/python3.13/site-packages:/nix/store/9c5kvk8cg158h4q1m2bz3lgyl6wl72d5-python3.13-aiosignal-1.4.0/lib/python3.13/site-packages:/nix/store/nk583ksnsl1fhhjv39hzp8vb9z3ich7x-python3.13-async-timeout-5.0.1/lib/python3.13/site-packages:/nix/store/i9aa0vpgj6gzvi76b0hcb2vf82jqr34m-python3.13-attrs-25.3.0/lib/python3.13/site-packages:/nix/store/3znk63iszn8zn4f053zkn965av0cqa7i-python3.13-frozenlist-1.7.0/lib/python3.13/site-packages:/nix/store/akq2y2xma65sjhr7fgv2590vjwvb3j4z-python3.13-multidict-6.6.4/lib/python3.13/site-packages:/nix/store/j13iankg4lg29map3my87hpj44cn2g8z-python3.13-propcache-0.3.2/lib/python3.13/site-packages:/nix/store/vsnv22b2xif1n7ww9d2ncnqwbf5p90wg-python3.13-yarl-1.21.1/lib/python3.13/site-packages:/nix/store/9cr28jn383lzb7ar2pph2k11ixl9vsyl-python3.13-aiodns-3.5.0/lib/python3.13/site-packages:/nix/store/izxgpfg4bgdy8y1nys61jcmgvxfclxyb-python3.13-brotli-1.1.0/lib/python3.13/site-packages:/nix/store/8dw4r1wkrm317r8rdj361djcbazj8ax7-python3.13-idna-3.10/lib/python3.13/site-packages:/nix/store/inad9j9l7kzijil10shqqbjxm7kgzkbg-python3.13-pycares-4.9.0/lib/python3.13/site-packages:/nix/store/h6slwajds0gmnandppisr0pzwaw0jssd-python3.13-cffi-2.0.0/lib/python3.13/site-packages:/nix/store/ilj4j6sdpb66qnpmcfzydxsb8qjbam9d-python3.13-pycparser-2.23/lib/python3.13/site-packages:/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python313.zip:/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13:/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/lib-dynload
RunMode=Gui
SplashAlignment=Bottom|Left
SplashInfoColor=#000000
SplashInfoPosition=6,75
SplashScreen=freecadsplash
SplashTextColor=#418FDE
SplashWarningColor=#CA333B
StartWorkbench=PartDesignWorkbench
UserAppData=/home/qbisi/.local/share/FreeCAD/
UserCachePath=/home/qbisi/.cache/FreeCAD/Cache/
UserConfigPath=/home/qbisi/.config/FreeCAD/
UserHomePath=/home/qbisi
UserMacroPath=/home/qbisi/.local/share/FreeCAD/Macro/
```
