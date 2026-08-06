From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wheelMetadataVersionPatchHook: init
Date: Thu, 06 Aug 2026 20:15:40 +0000
Message-ID: <549344.c5208840409@nixpkgs.nixlore.dev>
In-Reply-To: <549344@nixpkgs.nixlore.dev>
References: <549344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549344#issuecomment-5208840409
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the hook conceptually, but I'm not sold on having it replace `pyprojectVersionPatchHook`. Consider packages that read the pyproject.toml file or aquire the version dynamically at build time and write it to some file as `__version__ = "1.2.3"`. The fact that this hook happens after the build has concluded means that the build scripts will not have access to the patched version.
