From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avro-c: 1.12.1 -> 1.12.2
Date: Wed, 11 Nov 2026 10:27:42 +0000
Message-ID: <584818.c6793384371@nixpkgs.nixlore.dev>
In-Reply-To: <584818@nixpkgs.nixlore.dev>
References: <584818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584818#issuecomment-6793384371
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still getting a build error on buildserdes on x86:

```
tinycthread.h:467:21: error: conflicting types for 'pthread_once_t'; have '__once_flag'
  467 |   #define once_flag pthread_once_t
      |                     ^~~~~~~~~~~~~~
In file included from /nix/store/2f69qaci676cq5kr8svry3gbf6i6iqzi-glibc-2.44-57-dev/include/pthread.h:26,
                 from tinycthread.h:86:
/nix/store/2f69qaci676cq5kr8svry3gbf6i6iqzi-glibc-2.44-57-dev/include/bits/pthreadtypes.h:53:30: note: previous declaration of 'pthread_once_t' with type 'pthread_once_t' {aka 'int'}
   53 | typedef int __ONCE_ALIGNMENT pthread_once_t;
      |                              ^~~~~~~~~~~~~~
tinycthread.h:479:32: error: conflicting types for 'pthread_once'; have 'void(int *, void (*)(void))'
  479 |   #define call_once(flag,func) pthread_once(flag,func)
```
