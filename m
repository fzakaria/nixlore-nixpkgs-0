From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ksh93: init at 1.0.10
Date: Tue, 21 Oct 2025 15:42:42 +0000
Message-ID: <453889.c3427334081@nixpkgs.nixlore.dev>
In-Reply-To: <453889@nixpkgs.nixlore.dev>
References: <453889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453889#issuecomment-3427334081
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`-headerpad_max_install_names` needs to be added to `NIX_CFLAGS_COMPILE` on Darwin.

They rolled their own build system, which tries to set the install name, but it doesn’t work for what we need. If you `substituteInPlace` https://github.com/ksh93/ksh/blob/0f6866b6bebc26d003acb6f467d0694a8aea5177/src/cmd/INIT/dylink.sh#L139 to add `$INSTALLROOT/lib/` before `$lib_linkname` , does it work? It might even remove the need to fix the install names in `postFixup` and for the above workaround.
