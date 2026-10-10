From: "mdonoughe" <mdonoughe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SDL2_mixer: use vorbisfile
Date: Sat, 10 Oct 2026 21:10:49 +0000
Message-ID: <572514.c6102213391@nixpkgs.nixlore.dev>
In-Reply-To: <572514@nixpkgs.nixlore.dev>
References: <572514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572514#issuecomment-6102213391
X-GitHub-Login: mdonoughe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm just maintaining the existing pattern of disabling "shared" for everything. These configure options are really badly named. Disabling "music-ogg-vorbis-shared" undefines `OGG_DYNAMIC` (not shared), which controls whether libvorbisfile (not libogg or libvorbis) is dynamically loaded. It doesn't force the library to be statically linked, and in fact when you disable "music-ogg-vorbis-shared" in this case it's actually causing the shared library to be linked.

Dynamically loading these libraries by default doesn't make very much sense to me. Dynamically loading enables creating a downloadable, precompiled SDL library package where unused libraries can be deleted, or having blind optional dependencies where a package like wargus enables hidden functionality in SDL2_mixer by providing a copy of libvorbisfile, or building a game with a slightly smaller download size that only works correctly if the user happens to have a compatible version of libvorbisfile installed. For NixOS, instead of any of those things we want the library to be linked in the usual way so that the library becomes part of the derivation output and it works consistently. I assume that's why all the other relevant "shared" options were disabled.

If there should be a comment about this one, the order of the options should probably be changed to put all the disabling of "shared" together.
