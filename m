From: "Sighery" <Sighery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing-relay: add cert and key option
Date: Tue, 06 Oct 2026 05:27:37 +0000
Message-ID: <513794.c6009992864@nixpkgs.nixlore.dev>
In-Reply-To: <513794@nixpkgs.nixlore.dev>
References: <513794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513794#issuecomment-6009992864
X-GitHub-Login: Sighery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rhoriguchi That's a shame, but thanks for your work updating the PR nonetheless.

@r-vdp Hello! Hopefully you don't mind the ping. This is a related PR to #541149. [From the documentation](https://docs.syncthing.net/users/config.html) (both Syncthing and Syncthing Relay binaries use cert/key pairs the same way):

> `cert.pem`, `key.pem`
> The device’s ECDSA public and private key. These form the basis for the device ID. The key must be kept private.

The device ID is the reference used for everything: selecting which device you want to share files with, must be set in the relay connection URI, etc.

Without setting these values ahead of time, Syncthing and Syncthing Relay will generate new `cert.pem` and `key.pem` files in `dataDirectory` during the first execution, which in turn would produce a different ID.

The main Syncthing module already allows for setting these files, it just wasn't added to the Relay module for some reason.

And here I can assure you they are actual file paths, and the program will read off the files, no CLI flag `cat` trickery :laughing: . The relevant flag is `--keys="${dataDirectory}"`, which will look for the cert/key files in the given directory.
