From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qui: init service
Date: Wed, 07 Jan 2026 14:43:54 +0000
Message-ID: <472934.c3719202486@nixpkgs.nixlore.dev>
In-Reply-To: <472934@nixpkgs.nixlore.dev>
References: <472934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472934#issuecomment-3719202486
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Will do the following:
> 
>     * Remove `DynamicUser`
> 
>     * Add option for user/group so the service can get the right permissions for the downloaded files
> 
>     * Add hardening options to compensate for removing `DynamicUser`

These changes are implemented. Largely reused the hardening settings that are used for nemorosa (https://github.com/NixOS/nixpkgs/pull/462968). For that service the hardlinks are working. However there I did set `Umask = 0002` so the torrent client can download to the linking directory. As for this service cross-seeding is not the main point, I think we could leave this for the user to set. 

Personally I don't use the cross-seeding functionality so I can't check it 100%. If the sandboxing turns out to be too tight it can always be relaxed later. Basic functionality is there at the moment.
