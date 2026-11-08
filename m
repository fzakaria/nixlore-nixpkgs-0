From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mediatomb: drop obsolete gerbera config entries
Date: Sun, 08 Nov 2026 13:10:41 +0000
Message-ID: <584242.c6721907956@nixpkgs.nixlore.dev>
In-Reply-To: <584242@nixpkgs.nixlore.dev>
References: <584242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584242#issuecomment-6721907956
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if there are more than 2 `toMediaDirectory`, 2nd one hasn't the same indentation.

thank goddess, we don't all have to be yaml engineers, yet :sweat_smile: 

> seems like an update script could generate those sections and save it into nixpkgs to generate the config without hardcoding the sections. Maybe it is overengineering :'(

I'm also not super happy with how the mediatomb module handles config.

e.g. for playing with transcoding config, I've had to either hack into the module, or manage the whole config file myself: https://github.com/bendlas/nixpkgs/commit/e6bec16a15fc1579d3267abdf2d588881d5c6d71 https://github.com/bendlas/nixpkgs/commit/2c83f16edb57a0a21f8e3d4a54e74de0fb21c4ac

I think ideally, I'd like  use a `formats.xml` freeform module, and allow customizing the config file from nixos config. 

Then, `--create-config` could just be documented in the docstring to the customCfg option, for people wanting to run an existing config file ... :thinking:
