From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/config/i18n: unsupported locales detected: "C"
Date: Thu, 06 Nov 2025 13:11:49 +0000
Message-ID: <458078.c3497204241@nixpkgs.nixlore.dev>
In-Reply-To: <458078@nixpkgs.nixlore.dev>
References: <458078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458078#issuecomment-3497204241
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Again this goes back to the locale module trying to be too "smart", yet now we have to set _two_ NixOS options just to configure a locale. (And because the `/` is forcibly added, using the `C` locale is currently impossible.)

Though realistically any proper overhaul won't happen for at least a month. Your best option is to add the NixOS module to `disabledModules` and add your own module that works for your case, or use `applyPatches`, or a nixpkgs fork that you constantly rebase.

* #445666
* #409306
* #404758


@doronbehar @musjj
