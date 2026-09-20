From: "fdinel" <fdinel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tonelib-zoom: Broken since removal of webkitgtk_4_0 and potential hint for fix
Date: Sun, 20 Sep 2026 18:42:07 +0000
Message-ID: <518899.c5751830772@nixpkgs.nixlore.dev>
In-Reply-To: <518899@nixpkgs.nixlore.dev>
References: <518899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518899#issuecomment-5751830772
X-GitHub-Login: fdinel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @fkokosinski!
> Hi [@fdinel](https://github.com/fdinel)! We seem to have come to a similar solution w/r this package. See my PR here: [#562876](https://github.com/NixOS/nixpkgs/pull/562876).
> 
> My PR does considerably less than the snippet you pasted here, so I'd appreciate if you could take my changes for a spin. I've tested my changes against my Zoom B1X Four.
> 
> [@huths0lo](https://github.com/huths0lo) your input there would be appreciated as well :)

Looks good to me, it works on my system too!

Most of the "other stuff" in my patch here is to fix the dialogs not opening on my system, but I suspect this to be due to my system configuration and not a package issue.

For the records, here's my wrapping of your patch that makes it work on my system. Note that your patch is taken verbatim, with the dialogs fixup code added. So if you don't have problems with non-opening dialogs, you probably don't need all of this...

```nix
{ config, pkgs, ... }:
let
	lib = pkgs.lib;

	# 1. Package fix taken verbatim from PR #562876 (commit 428967d)
	tonelib-zoom-base = pkgs.callPackage (builtins.fetchurl {
		url = "https://raw.githubusercontent.com/NixOS/nixpkgs/428967d2b581ee155ee5d25da002fc1562d26254/pkgs/by-name/to/tonelib-zoom/package.nix";
		sha256 = "0gcd9z9fl0yvn6zbgqm5w3dq6b5dprx3z5hja167kif97z7q5pdd";
	}) { };

	# 2. kdialog
	kdialogPkg = lib.attrByPath [ "kdePackages" "kdialog" ] pkgs.kdialog pkgs;

	# 3. Package fixed for kdialog
	tonelib-zoom-fixed = tonelib-zoom-base.overrideAttrs (old: {
		nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [ pkgs.makeWrapper ];
		postFixup = (old.postFixup or "") + ''
			wrapProgram "$out/bin/ToneLib-Zoom" \
				--prefix PATH : "${lib.makeBinPath [ kdialogPkg pkgs.which ]}" \
				--prefix XDG_DATA_DIRS : "$(echo ${pkgs.gtk3}/share/gsettings-schemas/*)" \
				--set KDE_FULL_SESSION true
		'';
	});
in {
	users.users.myself = {
		packages = with pkgs; [
			tonelib-zoom-fixed
			# ...
		];
	};
}
```

I suggest we wait for a few other inputs saying your patch works on their system too and then close this issue.
