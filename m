From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsync2: 2.0.0-alpha-1-20230304 -> 2.0.0-alpha-1-20250926
Date: Fri, 24 Oct 2025 01:49:42 +0000
Message-ID: <453150.c3440367711@nixpkgs.nixlore.dev>
In-Reply-To: <453150@nixpkgs.nixlore.dev>
References: <453150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453150#issuecomment-3440367711
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `appimageupdate` is failing due to argagg and itself (I tested with argagg fix and zsync2 update and it still failed):
```
argagg> CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
argagg>   Compatibility with CMake < 3.5 has been removed from CMake.
argagg> 
argagg>   Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
argagg>   to tell CMake that the project requires at least <min> but has been updated
argagg>   to work with policies introduced by <max> or earlier.
argagg> 
argagg>   Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.
argagg> 
argagg> 
argagg> -- Configuring incomplete, errors occurred!
copying path '/nix/store/1d8pl2r39a7f2j2dmg5x08jidnky9qgl-qtwayland-5.15.17-dev' from 'https://cache.nixos.org/'...
error: Cannot build '/nix/store/cxvarg1lv2q010qhvz053168lrw74pwv-argagg-0.4.7.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/4dwda6c7l5s4pqhsi6v2bm9cw0xk1vaq-argagg-0.4.7
```
So this should fix argagg: https://github.com/NixOS/nixpkgs/pull/455090 and here appimageupdate/appimageupdate-qt: https://github.com/NixOS/nixpkgs/pull/455099
I tested the four packages together and everything build correctly and basic usage seems fine, but please give it a try if possible.
