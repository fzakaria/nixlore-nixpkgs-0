From: "manuelVo" <manuelVo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: eden: ui theming does not work
Date: Sat, 28 Feb 2026 19:37:02 +0000
Message-ID: <494154.c3977638275@nixpkgs.nixlore.dev>
In-Reply-To: <494154@nixpkgs.nixlore.dev>
References: <494154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494154#issuecomment-3977638275
X-GitHub-Login: manuelVo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that eden conditionally builds theming support depending on whether the required libraries are present at build time. Adding `kdePackages.plasma-integration` to the nativeBuildInputs (which shouldn't modify the libraries installed on the target system, afaik) enables theming support, while theming won't work even if `kdePackages.plasma-integration` is installed on the target system, but wasn't set as a build input. I've opened a PR accordingly (#495267).
