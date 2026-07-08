From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] glibc: read a per-DSO resolution-cache note (stat-storm #481620)
Date: Wed, 08 Jul 2026 11:52:03 +0000
Message-ID: <535735.rc3543672176@nixpkgs.nixlore.dev>
In-Reply-To: <535735.rc3499134124@nixpkgs.nixlore.dev>
References: <535735@nixpkgs.nixlore.dev> <535735.rc3499134124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535735#discussion_r3543672176
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/ldcache.patch b/pkgs/development/libraries/glibc/ldcache.patch
> @@ -0,0 +1,208 @@
> [...]
> ++              && note->n_type == NT_NIXOS_LD_CACHE
> ++              && memcmp (note + 1, ELF_NOTE_NIXOS, sizeof ELF_NOTE_NIXOS) == 0)
> ++            {
> ++              const char *desc = (const char *) note
> ++                                 + ELF_NOTE_DESC_OFFSET (note->n_namesz, align);
> ++              /* The descriptor must lie within the segment and end with two
> ++                 NULs (the empty pair terminating the needed/path-list).  */
> ++              if (note->n_descsz > 2

@domenkozar I don't know, maybe the `> 2` case does serve a purpose? I want to understand what the comment means, and which case it really covers.

> What would `"\0\0"` mean? If we didnt reject it here, would it be rejected somewhere else?
