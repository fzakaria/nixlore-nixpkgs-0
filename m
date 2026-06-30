From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] glibc: read a per-DSO resolution-cache note (stat-storm #481620)
Date: Tue, 30 Jun 2026 16:42:27 +0000
Message-ID: <535735.rc3500402573@nixpkgs.nixlore.dev>
In-Reply-To: <535735.rc3498884840@nixpkgs.nixlore.dev>
References: <535735@nixpkgs.nixlore.dev> <535735.rc3498884840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535735#discussion_r3500402573
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/ldcache.patch b/pkgs/development/libraries/glibc/ldcache.patch
> @@ -0,0 +1,208 @@
> [...]
> ++        align = 4;
> ++      const ElfW(Addr) start = (ElfW(Addr)) note;
> ++
> ++      while ((ElfW(Addr)) (note + 1) - start < size)
> ++        {
> ++          if (note->n_namesz == sizeof ELF_NOTE_NIXOS
> ++              && note->n_type == NT_NIXOS_LD_CACHE
> ++              && memcmp (note + 1, ELF_NOTE_NIXOS, sizeof ELF_NOTE_NIXOS) == 0)

Thanks! Should be fixed now, PTAL.
