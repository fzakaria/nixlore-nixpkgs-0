From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distroshelf: 1.0.15 -> 1.3.0
Date: Tue, 09 Dec 2025 19:46:38 +0000
Message-ID: <468565.c3633988555@nixpkgs.nixlore.dev>
In-Reply-To: <468565@nixpkgs.nixlore.dev>
References: <468565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468565#issuecomment-3633988555
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think both replacements can be done. Something like the following applied to the vte package:
```

    substituteInPlace src/spawn.cc \
      --replace-fail "/bin:/usr/bin" "/run/current-system/sw/bin"
    # Make path lookup default.
    substituteInPlace src/spawn.hh \
      --replace-fail "bool m_search_path{false}" "bool m_search_path{true}"
```
So we allow the use of PATH and have a fallback on user's binaries instead of falling back on "/bin:/usr/bin" which does not help much on NixOS.

I can add that as I read in the vte's code the only way to get m_search_path to be true is to call 'set_search_path()' which has only one call in the entire codebase.
