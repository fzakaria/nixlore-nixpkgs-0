From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: patch trigger paths
Date: Sat, 18 Oct 2025 05:54:11 +0000
Message-ID: <453115.r3352574144@nixpkgs.nixlore.dev>
In-Reply-To: <453115@nixpkgs.nixlore.dev>
References: <453115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453115#pullrequestreview-3352574144
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with the premise of this fix, but I think it might be better to apply this via a `$PATH` variable to avoid this kind of patching, that can be easily broken by new triggers being introduced or existing ones being changed

Maybe we could patch the `/bin/sh` interpreter of these scripts to a wrapped variant with `desktop-file-utils`, etc.? Or alternatively, add these programs to the systemd service's `$PATH` and let these triggers (probably? hopefully.) inherit it from there
