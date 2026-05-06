From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mrtg: fix build with gcc15
Date: Wed, 06 May 2026 05:16:06 +0000
Message-ID: <516338.c4385315128@nixpkgs.nixlore.dev>
In-Reply-To: <516338@nixpkgs.nixlore.dev>
References: <516338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516338#issuecomment-4385315128
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `-Werror` flag is causing issues on clang like this in `configure`:

```
conftest.c:43:6: error: incompatible redeclaration of library function 'strtoll' [-Werror,-Wincompatible-library-redeclaration]
   43 | char strtoll ();
      |      ^
conftest.c:43:6: note: 'strtoll' is a builtin with type 'long long (const char *, char **, int)'
```

It's possible to fix by toggling other flags but I think it's more future proof to remove the `-Werror` flag.
