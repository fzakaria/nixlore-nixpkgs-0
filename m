From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: respect separateDebugInfo setting
Date: Wed, 13 Aug 2025 07:32:08 +0000
Message-ID: <433122.r3114298887@nixpkgs.nixlore.dev>
In-Reply-To: <433122@nixpkgs.nixlore.dev>
References: <433122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433122#pullrequestreview-3114298887
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure about this. IIUC, debug info is enabled via `-ggdb` in `NIX_CFLAGS_COMPILE` in the `separate-debug-info.sh` setup hook. This means it's set independently of build systems. I also don't find any precedent for something like this - a build system's hook toggling this value.

The setup hook also has `NIX_RUSTFLAGS` etc. - maybe what you actually need is some other compiler specific set of flags in there?
