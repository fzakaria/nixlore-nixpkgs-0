From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: elogind
Date: Fri, 10 Jul 2026 20:47:49 +0000
Message-ID: <540473.c4939417363@nixpkgs.nixlore.dev>
In-Reply-To: <540473@nixpkgs.nixlore.dev>
References: <540473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540473#issuecomment-4939417363
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

likely fallout from https://github.com/NixOS/nixpkgs/pull/517918  (linux headers bump)

debian hit the same bug: https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1136764

should be solved by updating elogind to the latest upstream release, or we could follow debian and backport the upstream fix

   ```diff
   From: Yu Watanabe <watanabe.yu+github@gmail.com>
   Date: Tue, 24 Feb 2026 20:19:45 +0900
   Subject: errno-list: filter out EFSBADCRC and EFSCORRUPTED

   These are introduced in kernel v7.0.

   (cherry picked from commit 3cfb16998808a6ec8012a6120d0a82f0e1a0c8bb)
   (cherry picked from commit f870952f69c453aeef0b4022d32bba4769d84238)
   (cherry picked from commit 73e2fa308cfa49f599e104e599e1a479fd3d21e3)
   ---
    src/basic/generate-errno-list.sh | 10 +++++++---
    1 file changed, 7 insertions(+), 3 deletions(-)

   diff --git a/src/basic/generate-errno-list.sh b/src/basic/generate-errno-list.sh
   index f756b2e..491fa1b 100755
   --- a/src/basic/generate-errno-list.sh
   +++ b/src/basic/generate-errno-list.sh
   @@ -3,9 +3,13 @@
    set -eu
    set -o pipefail

   -# In kernel's arch/parisc/include/uapi/asm/errno.h, ECANCELLED and EREFUSED are defined as aliases of
   -# ECANCELED and ECONNREFUSED, respectively. Let's drop them.
   +# In kernel's arch/parisc/include/uapi/asm/errno.h, The following aliases are defined:
   +# ECANCELLED → ECANCELED
   +# EREFUSED → ECONNREFUSED
   +# EFSBADCRC → EBADMSG
   +# EFSCORRUPTED → EUCLEAN
   +# Let's drop them.

    ${1:?} -dM -include errno.h - </dev/null | \
   -       grep -Ev '^#define[[:space:]]+(ECANCELLED|EREFUSED)' | \
   +       grep -Ev '^#define[[:space:]]+(ECANCELLED|EREFUSED|EFSBADCRC|EFSCORRUPTED)' | \
           awk '/^#define[ \t]+E[^ _]+[ \t]+/ { print $2; }'
   ```
