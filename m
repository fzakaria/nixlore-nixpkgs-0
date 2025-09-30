From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia: packages precompile even after build stage when using `withPackages`
Date: Tue, 30 Sep 2025 06:20:18 +0000
Message-ID: <445298.c3350139495@nixpkgs.nixlore.dev>
In-Reply-To: <445298@nixpkgs.nixlore.dev>
References: <445298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445298#issuecomment-3350139495
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's possible we need to rethink the order that the `julia.withPackages` artifact machinery puts things onto the LD_LIBRARY_PATH. IIRC we normally put them at the end so that system-provided versions will be preferred. This is the right thing to do for graphics hardware specific libraries like OpenGL I think.

Do you know why your system has all that stuff in `LD_LIBRARY_PATH`? My NixOS system has nothing there by default. Maybe system-wide packages you've installed?
