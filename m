From: "Syndamia" <Syndamia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stevenblack-blocklist: entry "fe80::1%lo0 localhost" crashes dnsmasq, breaking DHCP on libvirt networks
Date: Sun, 07 Jun 2026 13:37:59 +0000
Message-ID: <525573.c4642833875@nixpkgs.nixlore.dev>
In-Reply-To: <525573@nixpkgs.nixlore.dev>
References: <525573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525573#issuecomment-4642833875
X-GitHub-Login: Syndamia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is caused by an inconsequential `dnsmasq` type mistake and `glibc` now making a fuss about it.

### Detailed explanation

The crash can occur on all `strcpy` invocations in `read_hostsfile` (found in `src/cache.c`; although in our case it happens on the second one):

```c++
	      /* If set, add a version of the name with a default domain appended */
	      if (option_bool(OPT_EXPAND) && domain_suffix && !fqdn && 
		  (cache = whine_malloc(SIZEOF_BARE_CREC + strlen(canon) + 2 + strlen(domain_suffix))))
		{
		  strcpy(cache->name.sname, canon);
		  strcat(cache->name.sname, ".");
		  strcat(cache->name.sname, domain_suffix);
```

```c++
	      if ((cache = whine_malloc(SIZEOF_BARE_CREC + strlen(canon) + 1)))
		{
		  strcpy(cache->name.sname, canon);
```

`sname` is declared as `char sname[SMALLDNAME];`, which is where our 50 character limit comes from: we're trying to copy a longer string into a 50-character "array".
However, if you look into the overall structure, this wouldn't cause a problem:

```c++
struct crec { 
  /* [...] */
  union {
    char sname[SMALLDNAME];
    union bigname *bname;
    char *namep;
  } name;
};
```

`sname` is in a union, meaning this 50 character limit is meant to be an access restriction on the underlying memory (which is of arbitrary size). We see in the `whine_malloc` inside our `if` that we're always allocating enough memory to store the entirety of `canon`.

In other words, the code should be `strcpy(cache->name.namep, canon);`, not `name.sname`. However, this *shouldn't* be a problem in practice, since at the pointer all needed memory is allocated, the only problem is the data type.

A proper fix has been made in commit `ceab392c600bb6c9d587ab6897121d1f55b54511` of `dnsmasq` (available from version v2.93test4 onward).

Now, this should've been causing a crash for a long while, since the `sname` *mistake* has been in the codebase for a LONG time (we're talking upwards of 15 years). But `glibc` has never made a fuss about it, I believe they've made some change between version 2.40 and 2.42, but haven't been successful in identifying the culprit.

Do note, new `glibc` still crashes if you only change `sname` to `namep`. The entire fix is needed!

### Fixes

This can be worked around in multiple ways:

1. Waiting for `dnsmasq` version 2.93
2. Removing all long domains from the blocklist (from personal testing, there are ~240 of them). I've done this with a `nixpkgs` overlay:

```nix
_: _: {
  stevenblack-blocklist = prev.stevenblack-blocklist.overrideAttrs (_: {
    postPatch = ''
      sed -i '/^0\.0\.0\.0 [^ ]\{50,\}/d' hosts
    '';
  });
}
```

3. Patching `dnsmasq`. The downside is you'll be recompiling it, though it does build pretty quickly. Using an overlay:

```nix
final: prev: {
  dnsmasq = prev.dnsmasq.overrideAttrs (prevAttrs: {
    patches = prevAttrs.patches ++
      (if prevAttrs.version == "2.92rel2"
      then [ ./0001-Improve-memory-allocation-for-etc-hosts-etc.patch ]
      else [ ]);
  });
}
```

To get the patch file, run the following commands and copy `0001-Improve-memory-allocation-for-etc-hosts-etc.patch` where your overlay is located:

```nix
git clone http://thekelleys.org.uk/git/dnsmasq.git
git format-patch -1 ceab392c600bb6c9d587ab6897121d1f55b54511
```
