From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/services.ente Configure virtual host for albums instead of alias
Date: Sat, 08 Aug 2026 10:58:16 +0000
Message-ID: <545460.c5225799358@nixpkgs.nixlore.dev>
In-Reply-To: <545460@nixpkgs.nixlore.dev>
References: <545460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545460#issuecomment-5225799358
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the albums app's web fallback for join album is still [hard-coded to `https://photos.ente.com`](https://github.com/ente-io/ente/blob/photos-v1.3.58/web/apps/albums/src/public-album/access/services/join-public-album-redirect.ts#L15-L23). And if i am not mistaken this is used for non-android clients and after some form [weird timeout on android](https://github.com/ente-io/ente/blob/photos-v1.3.58/web/apps/albums/src/public-album/access/services/join-public-album-redirect.ts#L100-L112).

Either this got added recently or I forgot to add that url in the [substitution list](https://github.com/NixOS/nixpkgs/blob/59d345ef6f406e5064dd34b63ab132da74f5575e/pkgs/by-name/en/ente-web/package.nix#L84-L90), so we probably need to add `https://photos.ente.com` there to make it work.

So clicking on "join album" should redirect users to the official ente instance currently (and leak the access token while doing so), but from what you two wrote it sounds like it worked for you already?
