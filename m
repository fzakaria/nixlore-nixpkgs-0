From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/programs/firejail.nix: Cannot confine the application using AppArmor
Date: Sun, 04 Jan 2026 17:41:09 +0000
Message-ID: <476123.c3708281842@nixpkgs.nixlore.dev>
In-Reply-To: <476123@nixpkgs.nixlore.dev>
References: <476123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476123#issuecomment-3708281842
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One potential idea i have is setting
```nix
security.apparmor.packages = pkgs.firejail;
security.apparmor.policies.firejail-default.path = "${pkgs.firejail}/etc/apparmor.d/firejail-default";
```
This *should* load the firejail package into the apparm or include path (make abstractions available), and the defiend policy should then be loaded in enforce mode. Whether it actually works on nixos is questionable though.
