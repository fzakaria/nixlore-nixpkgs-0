From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sdl2-compat: pkg-config failures when including core and extra libraries
Date: Mon, 14 Jul 2025 17:49:07 +0000
Message-ID: <425109.c3070442692@nixpkgs.nixlore.dev>
In-Reply-To: <425109@nixpkgs.nixlore.dev>
References: <425109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425109#issuecomment-3070442692
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Static linking of libraries in top level packages is not really supported. It's actually an issue that these packages ship static archives in the first place since some derivations may accidentally link them and cause conflicts if other dependencies link them dynamically.

If you want statically linkable libraries you should use `pkgs.pkgsStatic` though most of the SDL packages will fail since derivations weren't written with that in mind.
