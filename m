From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] glibc: read a per-DSO resolution-cache note (stat-storm #481620)
Date: Tue, 07 Jul 2026 17:23:48 +0000
Message-ID: <535735.rc3538420148@nixpkgs.nixlore.dev>
In-Reply-To: <535735.rc3499134124@nixpkgs.nixlore.dev>
References: <535735@nixpkgs.nixlore.dev> <535735.rc3499134124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535735#discussion_r3538420148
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

@domenkozar I still find this odd: It now is

```
+                 [..].  descsz >= 2 is required for the two reads
+                 below; > 2 also rejects a bare "\0\0" descriptor carrying no
+                 pairs.
```

I can see how the "at least 2" check is required for the `strlen`-advancing `_dl_lookup_nixos_cache` loop below to terminate correctly.

But the justification to use `n_descsz > 2` instead seems handwavy to me.

What would `"\0\0"` mean? If we didnt reject it here, would it be rejected somewhere else? If yes, this code should probably be just `>= 2`.

Also, I smell some unwritten contracts in here between `patchelf` and this code. For example, what would `"\0"` be as a descriptor, and why would it not be valid?
