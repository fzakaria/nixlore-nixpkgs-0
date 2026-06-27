From: "haansn08" <haansn08@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] acme-redirect: init at 0.8.1
Date: Sat, 27 Jun 2026 18:32:39 +0000
Message-ID: <531236.c4820128497@nixpkgs.nixlore.dev>
In-Reply-To: <531236@nixpkgs.nixlore.dev>
References: <531236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531236#issuecomment-4820128497
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now placed the file [`acme-redirect.tmpfiles`](https://github.com/kpcyrd/acme-redirect/blob/main/contrib/systemd/acme-redirect.tmpfiles) in a directory where `systemd.tmpfiles.packages` will find it. There seems to be no NixOS option that would pick up [`acme-redirect.sysusers`](https://github.com/kpcyrd/acme-redirect/blob/main/contrib/systemd/acme-redirect.sysusers), so users of the package would have to create the user and group manually:
```nix
# nix-build ~/nixpkgs-from-this-pr/nixos -A vm -I nixos-config=./this-file.nix
{ config, pkgs , ...}:
{
  systemd.sysusers.enable = true;
  users.users.root.initialPassword = "12345";
  
  # necessary because there is no nixos option systemd.sysusers.packages
  users.users.acme-redirect = {
  	isSystemUser = true;
  	group = "acme-redirect";
  };
  users.groups.acme-redirect = {};
  
  environment.systemPackages = [
    pkgs.acme-redirect
  ];
  systemd.packages = [
    pkgs.acme-redirect
  ];
  systemd.tmpfiles.packages = [
  	pkgs.acme-redirect
  ];
  environment.etc = {
  	"acme-redirect.conf".text = ''
  	  [acme]
  	  acme_url = "https://localhost/default/is/lets-encrypt/dont/bother/them"
  	'';
  	"acme-redirect.d/example.conf".text = ''
  	   [cert]
  	   name = "example.com"
  	   dns_names = [
  	    "example.com",
  	    "conference.example.com"
  	   ]
  	   exec = [
  	    "/usr/bin/prosodyctl --root cert import /var/lib/acme-redirect/live-pem/",
  	    "systemctl reload nginx"
  	   ]
  	'';
  };
}
```
