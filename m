From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tzpfms: init
Date: Tue, 26 May 2026 07:14:18 +0000
Message-ID: <517991.c4541509398@nixpkgs.nixlore.dev>
In-Reply-To: <517991@nixpkgs.nixlore.dev>
References: <517991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517991#issuecomment-4541509398
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could be totally wrong here and may be misunderstanding how systemd credentials are relevant here, but I am not sure this is the right choice (https://systemd.io/CREDENTIALS/):

> Service credentials are accessible to service code as regular files, the path to access them is derived from the environment variable $CREDENTIALS_DIRECTORY.

The 'problem' with tzpfms is that there's not really a file anywhere. It seals a ZFS encryption key in the TPM (which may be TPM PIN protected) and unseals it at boot, and then uses it to unlock a ZFS dataset so it can later mount without returning EPERM (and, as such, links against both trousers and libzfs so it can do this).

My understanding with Clevis is that it's much more flexible and supports something like a keyfile whereas this doesn't really, and uses TPM2 persistent handles.
