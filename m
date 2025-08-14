From: "tnytown" <tnytown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencascade-occt: add optional vtk dependency
Date: Thu, 14 Aug 2025 04:05:12 +0000
Message-ID: <433252.c3186754468@nixpkgs.nixlore.dev>
In-Reply-To: <433252@nixpkgs.nixlore.dev>
References: <433252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433252#issuecomment-3186754468
X-GitHub-Login: tnytown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, just tried to add `opencascade-occtWithVtk` and I'm realizing that `build123d` needs a special `vtk` for `opencascade-occt` that doesn't really make sense to put in `opencascade-occtWithVtk`; namely:

https://github.com/NixOS/nixpkgs/blob/7f6a6a7f8834163ddbf363525d745c45ec57f49d/pkgs/development/python-modules/cadquery-ocp/default.nix#L53-L56
 
WDYT about having `pythonSupport = true` and `mpiSupport = false` here? IMO it doesn't make much sense but since `build123d` is going to be the only consumer maybe it can be justified?
