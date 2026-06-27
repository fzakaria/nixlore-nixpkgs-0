From: "Diax170" <Diax170@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bezel: 1.0.0 -> 1.1.0, nixos/bezel: init
Date: Sat, 27 Jun 2026 08:08:31 +0000
Message-ID: <534821.c4816006535@nixpkgs.nixlore.dev>
In-Reply-To: <534821@nixpkgs.nixlore.dev>
References: <534821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534821#issuecomment-4816006535
X-GitHub-Login: Diax170
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I found some time and the Bezel module now uses `services.udev.extraRules` again. There's a `services.bezel.enableUdevRules` which enable the extra rule. But I'm not sure whether it sould also enable [`hardware.uinput.enable`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/hardware/uinput.nix) (it currently doesn't) since it also contains udev rules. And it seems like the input group already has access to `/dev/input/event*` so the rules are probably redundant
