From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_libyang:_lyb=5Fread=5Fstring()_integer_overflow_=E2=86=92_h?= =?utf-8?q?eap_buffer_overflow?=
Date: Fri, 15 May 2026 15:43:27 +0000
Message-ID: <520496.c4461193225@nixpkgs.nixlore.dev>
In-Reply-To: <520496@nixpkgs.nixlore.dev>
References: <520496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/520496#issuecomment-4461193225
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unfortunately `frr`, which is still using `libyang-3.13.6`, does not compile with recent `libyang-5.4.9`:

    ./lib/yang.h:968:30: error: unknown type name 'LYD_ANYDATA_VALUETYPE'

And https://github.com/CESNET/libyang/commit/73da1db8fc14802e4f8fc64d022011a6f9d514db (what seems to be the fixing commit) does not apply to `libyang-3.13.6`, it would have to be adapted.
