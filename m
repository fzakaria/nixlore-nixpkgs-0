From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sdl2-compat: pkg-config failures when including core and extra libraries
Date: Mon, 14 Jul 2025 22:01:00 +0000
Message-ID: <425109.c3071166719@nixpkgs.nixlore.dev>
In-Reply-To: <425109@nixpkgs.nixlore.dev>
References: <425109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425109#issuecomment-3071166719
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why does it break though? I would think you should be able to statically compile if only for personal use?

When you link statically, the `Requires.private` field of `.pc` files kicks in since now you need to link dependencies which are normally linked to the shared library to your own executable (e.g., for `SDL2_image` that would be `libtiff-4 libwebpdemux libwebp`). However, these dependencies are not visible in your dev shell, only inside the derivation of the library so when `pkg-config` is trying to produce flags for compiler it cannot find the `.pc` files of these dependencies thus reporting error.

You could work around that by manually listing these private dependencies (and their private dependencies, and theirs, and so on) inside your dev shell but that is a brittle solution and may stop working in the future.
