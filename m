From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hyperscan: cleanup, fix CMake 4 compatibility
Date: Mon, 27 Oct 2025 09:46:42 +0000
Message-ID: <455992.c3450378357@nixpkgs.nixlore.dev>
In-Reply-To: <455992@nixpkgs.nixlore.dev>
References: <455992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455992#issuecomment-3450378357
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I noticed there is one PR for this package already #450025, but it doesn't include cleanup or the python derivation.

Maybe we can merge this one then.
I was not able to fix the python module which fails building `hyperscan.override { withStatic = true; }` with:
```
CMake Error at pcre/CMakeLists.txt:843 (GET_TARGET_PROPERTY):
  The LOCATION property may not be read from target "pcretest".  Use the
  target name directly with add_custom_command, or use the generator
  expression $<TARGET_FILE>, as appropriate.
```
This PR still fixes the regular `hyperscan` build.
