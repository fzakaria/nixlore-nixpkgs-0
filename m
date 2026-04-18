From: "wishstudio" <wishstudio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tilem: fix build with GCC 15
Date: Sat, 18 Apr 2026 06:48:17 +0000
Message-ID: <509119.c4273056643@nixpkgs.nixlore.dev>
In-Reply-To: <509119@nixpkgs.nixlore.dev>
References: <509119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509119#issuecomment-4273056643
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes there is only one problematic line, a single `substituteInPlace` fixes the problem:

```
substituteInPlace gui/macro.c --replace-fail "tilem_macro_new(emu);" "tilem_macro_new();"
```
