From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] glibc: read a per-DSO resolution-cache note (stat-storm #481620)
Date: Tue, 30 Jun 2026 12:58:33 +0000
Message-ID: <535735.rc3498884840@nixpkgs.nixlore.dev>
In-Reply-To: <535735.patch.96d38a2a84bc@nixpkgs.nixlore.dev>
References: <535735@nixpkgs.nixlore.dev> <535735.patch.96d38a2a84bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535735#discussion_r3498884840
X-GitHub-Login: nh2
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

Pitting my Claude against your Claude:

Expand LLM output
### 1. Out-of-bounds read of the note name (minor, trusted input)
In `_dl_find_nixos_cache` the loop guard only proves the `Nhdr` header fits:
```c
while ((ElfW(Addr)) (note + 1) - start < size)
  {
    if (note->n_namesz == sizeof ELF_NOTE_NIXOS
        && note->n_type == NT_NIXOS_LD_CACHE
        && memcmp (note + 1, ELF_NOTE_NIXOS, sizeof ELF_NOTE_NIXOS) == 0)  /* reads 6 bytes */
```
The 6 name bytes read by `memcmp` are not bounds-checked against `size`. The descriptor *is* validated later, but the name comparison happens first. A crafted/truncated final note could read past the segment. Low risk (trusted binaries), but it's an asymmetry.

Pointing that out seems correct to me. `memcmp`'ing 6 bytes over the buffer at `note + 1` when it's unclear whether how long that buffer at `note + 1` is, seems to at least raise some "hmm is this correct?" feelings.

It seems cleaner to first compare against `size = phdr->p_memsz` to ensure that whatever we're `memcmp`ing against ist at least our 6 bytes long, or at least add a comment to say why that's unnecessary.

(My Claude has a couple other remarks, but I'm starting with this one because it's easy to understand that even without knowing the rest of glibc's loader code.)
