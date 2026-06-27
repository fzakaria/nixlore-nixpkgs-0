From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimp: install missing pygimp.interp for plugins
Date: Sat, 27 Jun 2026 12:56:10 +0000
Message-ID: <536022.c4817619911@nixpkgs.nixlore.dev>
In-Reply-To: <536022@nixpkgs.nixlore.dev>
References: <536022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536022#issuecomment-4817619911
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GIMP is already wrapped with the Python interpreter on PATH. Unfortunately, this might be a preferred solution over `pygimp.interp` – if a third-party extension requires extra Python packages, we would not be able to add it in `wrapper.nix` (though unlike with Inkscape, I have not seen such extensions yet).

You are possiblt seeing a regression caused by enabling `__structuredAttrs`, which was fixed by https://github.com/NixOS/nixpkgs/commit/b5f702439e92f29dce5cd933a8f0cfe7baf46d19.
