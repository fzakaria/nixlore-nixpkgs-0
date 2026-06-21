From: "vmfunc" <vmfunc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfsdump: fix buffer overflow crash
Date: Sun, 21 Jun 2026 08:26:04 +0000
Message-ID: <533325.r4539404383@nixpkgs.nixlore.dev>
In-Reply-To: <533325@nixpkgs.nixlore.dev>
References: <533325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533325#pullrequestreview-4539404383
X-GitHub-Login: vmfunc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

had a poke at this since its in my lane. diagnosis is right, `dh_name[6]` in `direnthdr_t` (common/content_inode.h:312) is a fake flexible array, the actual record is `malloc(sz)` in dump_dirent w/ `sz = offsetofmember(dh_name) + namelen + 1` (dump/content.c:5118) and theres a `sz > direntbufsz` check before the copy. so genuine false positive, the alloc holds the name fine, fortify's just tripping on the declared [6] not a real short write.

the fix is where id poke tho. `hardeningDisable = [ "fortify" ]` drops fortify for the whole pkg. and the obvious scoped fix, making `dh_name` a real `[]` FAM, isnt free here, that [6] is load-bearing for `DIRENTHDR_SZ` (24), the arch_xlate BXLATE paths n the on-media record layout, so flipping it changes the struct size + format constants.

cleaner imo is to copy thru the offset the code already computes, strcpy into `(char *)dhdrp + name_offset` instead of `dhdrp->dh_name`, fortify cant size a computed char* so it goes quiet n the rest of the binary keeps hardening. `-fno-strict-flex-arrays` scoped to that TU would do it too. wdyt? happy to be wrong if u want the simple route. link to an upstream fix if theres one would be gd too.
