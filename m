From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDunePackage: enable __structuredAttrs
Date: Thu, 04 Jun 2026 07:17:39 +0000
Message-ID: <527856.c4619900782@nixpkgs.nixlore.dev>
In-Reply-To: <527856@nixpkgs.nixlore.dev>
References: <527856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527856#issuecomment-4619900782
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

first commands to warm up the cache before nixpkgs-review (which tends to OOM my machine)...
```
for package in stog orpie google-drive-ocamlfuse jackline; do nix-build -A $package; done; # from rg -l buildDunePackage pkgs/applications

for package in $(rg buildDunePackage pkgs/by-name/ -l | sed 's/\// /g' | awk '{print $4}'); do nix-build -A $package; done;

```
