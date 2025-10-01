From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchFromSavannah: deprecate
Date: Wed, 01 Oct 2025 06:18:41 +0000
Message-ID: <435964.c3354906464@nixpkgs.nixlore.dev>
In-Reply-To: <435964@nixpkgs.nixlore.dev>
References: <435964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435964#issuecomment-3354906464
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re @normalcea

"similar" from the doc is quite open to interpretation.  As I said above, we need to improve the doc.

BTW, I do not think "similar" means other fetchers should also support fallback from `fetchzip` to `fetchgit`.

For fetchers that do not have the `fetchgit` fallback now, are there real use cases needing `fetchgit` fallback? 


---


Re renaming `fetchFromSavannah` to `fetchSavannahSnapshot` 

"snapshot" does not add more meaning, I think, because  `fetchFrom*` fetchers almost all fetch snapshots.

In addition, if we do that rename, what should be the new implementation of `fetchFromSavannah`?

---

Re @philiptaron's first thought

I am not sure if you have read https://www.mail-archive.com/bug-gnulib%40gnu.org/msg48636.html or not.  My conclusion after reading that is savannah only disables cgit snapshots when savannah is under DDoS attack or for some specific repos.  Cgit snapshot is an interface and `fetchFromSavannah` is reliable.  In fact, as a heavy user of `fetchFromSavannah`, `emacs-overlay` only had issues with `fetchFromSavannah` when savannah was under DDoS attack.

In addition, `fetchFromSavannah` is not replaceable in some cases.  See https://github.com/NixOS/nixpkgs/pull/435964#discussion_r2355787643

I do not quite understand @philiptaron's second thought since I am not a native English speaker. So I won't comment on that.

---

Conclusion: extending doc of `fetchFromSavannah` (maybe like this) is enough

> Only use `fetchFromSavannah` when you really want to fetch snapshots.  If possible, prefer `fetchzip`/`fetchurl` or `fetchgit`.
