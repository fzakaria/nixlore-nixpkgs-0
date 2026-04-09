From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blender: crashes after connecting denoising albedo to the oidn node with the accurate prefilter
Date: Thu, 09 Apr 2026 16:13:26 +0000
Message-ID: <508283.c4215722101@nixpkgs.nixlore.dev>
In-Reply-To: <508283@nixpkgs.nixlore.dev>
References: <508283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508283#issuecomment-4215722101
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce, but only with CPU compositor. GPU compositing works fine (perhaps you have a node in your graph that disables GPU compositing implicitly?).

This behavior seems to [be documented](https://developer.blender.org/docs/handbook/tooling/asan/#incompatible-tbb-rtld_deepbind-flag-error), FWIW. But we don’t set `WITH_COMPILER_ASAN`, so something else in Nixpkgs tooling must be enabling it.
