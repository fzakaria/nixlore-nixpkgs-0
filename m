From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stable-diffusion-cpp: master-1104-5dcfa79 -> 1141-e637c7b, make updater drop master- prefix in tag
Date: Fri, 27 Nov 2026 00:30:22 +0000
Message-ID: <593893.c7206516484@nixpkgs.nixlore.dev>
In-Reply-To: <593893@nixpkgs.nixlore.dev>
References: <593893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593893#issuecomment-7206516484
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strictly speaking, I see nothing that requires stripping the hash at the end, and it is a bit touchier than a constant string.

I consider this an update, to what needs to be the new version. Given that the entire point is to _generate_ the update, there is no remotely reasonable flow that yields two commits, and semantically it is just an update.

Theoretically, nixpkgs-update is supposed to use updateScript in the same way as `maintainers/update.nix`. Experimentally, the ergonomics of running nixpkgs-update locally is questionable. It seems to make a new checkout from master. So, who knows.

(All this is busywork anyway, `nix-env` version handling has not been a good idea to use _ever_ and definitely not in the last decade, etc.)
