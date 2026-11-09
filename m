From: "pgattic" <pgattic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] horizon: init at 0.2.87 & 2026-12-07
Date: Mon, 09 Nov 2026 20:44:47 +0000
Message-ID: <580999.c6750999659@nixpkgs.nixlore.dev>
In-Reply-To: <580999@nixpkgs.nixlore.dev>
References: <580999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580999#issuecomment-6750999659
X-GitHub-Login: pgattic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One minor thing: it looks like Horizon launcher currently adds some .desktop files to the user's `.local/share/applications` directory at runtime. Since this Nix package already provides a desktop file, that is redundant.

I'd recommend putting a `substituteInPlace` clause that removes that logic from the Rust code. That would be a little bit brittle, but would help keep the package from unnecessarily polluting the user's home dir. Let me know if you'd like me to figure that out and propose the change I mean, or if you got it.
