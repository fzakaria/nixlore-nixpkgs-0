From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nocturne: clean up dependencies for version 1.2.1
Date: Fri, 29 May 2026 20:37:00 +0000
Message-ID: <525632.rc3326798318@nixpkgs.nixlore.dev>
In-Reply-To: <525632.patch.c36dd131bfec@nixpkgs.nixlore.dev>
References: <525632@nixpkgs.nixlore.dev> <525632.patch.c36dd131bfec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525632#discussion_r3326798318
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nocturne/package.nix b/pkgs/by-name/no/nocturne/package.nix
> @@ -2,80 +2,72 @@
> [...]
>      python3
>    ];
> -
>    buildInputs = [
> -    gtk4
>      libadwaita
> -    libsecret
> -    python3

without python3 the only reference in the output is to the PYTHONPATH, and not the python interpreter
(`fd . result -tf -x strings | grep python`)
