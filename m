From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.formats.toml: strings are generated in single quotes, which isn't recognized by some programs
Date: Sun, 26 Apr 2026 07:36:25 +0000
Message-ID: <513610.c4321542475@nixpkgs.nixlore.dev>
In-Reply-To: <513610@nixpkgs.nixlore.dev>
References: <513610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513610#issuecomment-4321542475
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bummer.

Literal strings are part of the [TOML spec since 0.3.0](https://toml.io/en/v0.3.0) - released in 2014. So affected packages are at least 12 years behind the spec or just outright non-compliant. 

But as [go-toml is quite explicit of not supporting double quotes here](https://github.com/pelletier/go-toml#keys-and-strings-are-single-quoted), and https://github.com/NixOS/nixpkgs/pull/512319 was introduced to fix breakage in https://github.com/NixOS/nixpkgs/pull/510585, I am out of ideas here atm and lack time to come up with a better solution.

So the easiest way out might just be to revert both of them, and fallback to the older remarshal-based implementation while just eating up the ~70% increase in performance and ~96% increase in closure size. WDYT @zimbatm?
