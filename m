From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] glibc: read a per-DSO resolution-cache note (stat-storm #481620)
Date: Tue, 30 Jun 2026 22:22:59 +0000
Message-ID: <535735.rc3502164132@nixpkgs.nixlore.dev>
In-Reply-To: <535735.rc3499134124@nixpkgs.nixlore.dev>
References: <535735@nixpkgs.nixlore.dev> <535735.rc3499134124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535735#discussion_r3502164132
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

> 2 also rejects a bare "\0\0" carrying no pairs

@domenkozar It now says

```
+                 NULs: the NUL terminating the final path-list string, and the
+                 empty needed-string that terminates the (needed, path-list)
+                 pair sequence.  This trailing pair
```

* What's an "_empty needed-string_ that terminates the pair sequence"? Please explain.
