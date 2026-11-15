From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] rustplatform.cargoSetupHook: force common system libs
Date: Sun, 15 Nov 2026 06:07:29 +0000
Message-ID: <537108.c6890136171@nixpkgs.nixlore.dev>
In-Reply-To: <537108@nixpkgs.nixlore.dev>
References: <537108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537108#issuecomment-6890136171
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It also allows overlays to affect packages that would otherwise not be affected. For example, I have a bunch of VLC patches that fix bluetooth headphone playback being out of tune and a few other minor annoyances. I don't have to use VLC to get the benefit of that, any other libvlc-based player benefits from those patches. However, if a rust package vendored its own libvlc, it would still have the 'bluetooth headphones play N cents sharp depending on the file type' bug and drive me bananas.

It *also* helps make it clear what dependencies a package actually uses, for e.g. when auditing the dependency graph of a package.

Finally, for dynamically linked packages, it saves a little bit of disk space by not duplicating the library contents inside the binary.
