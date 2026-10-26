From: "welololol" <welololol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxst: 0.5.0 -> 0.5.4
Date: Mon, 26 Oct 2026 01:37:53 +0000
Message-ID: <579006.c6406306953@nixpkgs.nixlore.dev>
In-Reply-To: <579006@nixpkgs.nixlore.dev>
References: <579006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579006#issuecomment-6406306953
X-GitHub-Login: welololol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out that's some deeper issue that just the version being off, I think the entirity of the opus codec does not function with nix(os). LXST depends on this PyOgg which then in this file https://github.com/TeamPyOgg/PyOgg/blob/master/pyogg/opus.py  dynamically attempts to find the opus library on the system, which fails in nixos system. Codec2 and Codec3 work fine however cause they are dependent on a different library.

I've been bashing my head even figuring out where this issue came from and I have no idea how to properly wrap python here, so any help would be appreciated.
