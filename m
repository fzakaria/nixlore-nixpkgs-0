From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libressl: use the host CA bundle like openssl
Date: Wed, 28 Oct 2026 18:26:47 +0000
Message-ID: <576513.c6477211548@nixpkgs.nixlore.dev>
In-Reply-To: <576513@nixpkgs.nixlore.dev>
References: <576513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576513#issuecomment-6477211548
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing the `cacert` dependency would undo the behavior introduced by @cvengler in #540702. (The dependency was already there, but not used correctly, so effectively #540702 introduced the usage.)

I think it does make sense to default to a path in `/etc` rather than `/nix/store`, in order to respond to CA changes quickly without having to rebuild the world, so I think the new behavior makes sense, but I am curious about @cvengler’s use case. If the path needs to be configurable, we could make `hostCaFile` a package argument with default value, so it can be overridden to `"${cacert}/etc/ssl/certs/ca-bundle.crt"` when you do want a hard-coded CA bundle.

(I will be away for a few days until Monday, I am fine with either solution so feel free to merge either way, because there is some time pressure on this one.)
