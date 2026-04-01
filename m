From: "TRPB" <TRPB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/kea: Kea services should have RuntimeDirectoryPreserve=False by default
Date: Wed, 01 Apr 2026 19:08:19 +0000
Message-ID: <505771.c4172370415@nixpkgs.nixlore.dev>
In-Reply-To: <505771@nixpkgs.nixlore.dev>
References: <505771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505771#issuecomment-4172370415
X-GitHub-Login: TRPB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's set to true because the various kea services share the same runtime directory.

Aha, makes sense.  I am only using IPv4 so didn't encounter any issues setting it to false.

I wonder if we need to separate it into `/run/kea4` and `/run/kea6` per service then since the current problem persists: If the service crashes the lockfile remains and the service cannot restart without manual intervention
