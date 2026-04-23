From: "cappuccinocosmico" <cappuccinocosmico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emissary: include necessary dynamic library guis, and 0.3.1 -> 0.4.0
Date: Thu, 23 Apr 2026 13:23:37 +0000
Message-ID: <510027.c4304722091@nixpkgs.nixlore.dev>
In-Reply-To: <510027@nixpkgs.nixlore.dev>
References: <510027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510027#issuecomment-4304722091
X-GitHub-Login: cappuccinocosmico
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `cargoBuildFlags = [ "--features" "web-ui" ];`
> 
> I'm pretty sure we have `cargoFeatures` or something of the sort.

Yeah we totally do. According to this: https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rust.section.md, the best way to get this set up would be to add:
```nix
{
  cargoHash = "sha256-cP1ddtppcSUhl2G2C/Pd4+C/xqlB27/D12t5lFUfChQ=";
  # New Block:
  buildFeatures = [
    "web-ui"
    "native-ui"
  ];
}
```
After the 0.4.1 release, which should include a fix to allow both features to be compiled at the same time: 
https://github.com/eepnet/emissary/issues/344
https://github.com/eepnet/emissary/pull/348
