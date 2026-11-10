From: "samirbgno" <samirbgno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] activitywatch: 0.13.2 -> 0.14.2
Date: Tue, 10 Nov 2026 21:33:48 +0000
Message-ID: <578526.rc4530808463@nixpkgs.nixlore.dev>
In-Reply-To: <578526.rc4430635079@nixpkgs.nixlore.dev>
References: <578526@nixpkgs.nixlore.dev> <578526.rc4430635079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578526#discussion_r4530808463
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/activitywatch/default.nix b/pkgs/applications/office/activitywatch/default.nix
> @@ -190,14 +202,7 @@ rec {
> [...]
> -    cargoHash = "sha256-E89E/LWBPHtb6vX94swodmE+UrWMrzQnm8AO5GeyuoA=";
> -
> -    patches = [
> -      # Override version string with hardcoded value as it may be outdated upstream.
> -      (replaceVars ./override-version.patch {
> -        version = sources.rev;
> -      })
> -    ];

turns out it was still needed, the old patch stopped applying because upstream moved that logic to a new file, but Cargo.toml still says 0.14.0 so the server was reporting the wrong version. replaced it with a substituteInPlace and now it shows 0.14.2, thanks for catching it!
