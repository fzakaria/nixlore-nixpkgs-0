From: "aurelivia" <aurelivia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/uwsm: Could not find entry
Date: Thu, 05 Feb 2026 15:29:56 +0000
Message-ID: <485123.c3854398211@nixpkgs.nixlore.dev>
In-Reply-To: <485123@nixpkgs.nixlore.dev>
References: <485123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485123#issuecomment-3854398211
X-GitHub-Login: aurelivia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GamerBene19 Here's the relevant section which adds that directory. It's conditional on `services.displayManager.enable` being true.
https://github.com/NixOS/nixpkgs/blob/dff624a8c888d98be1a7648651f0fa8e0cc43acf/nixos/modules/services/display-managers/default.nix#L218-L220
I have no idea why any of this was changed, but it seems like if UWSM is not meant to be used with `displayManager`, then it's module will have to be changed to handle it's `waylandCompositors` option independently of it.
