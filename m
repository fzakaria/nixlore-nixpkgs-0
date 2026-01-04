From: "Danl2620" <Danl2620@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracy: 0.11.1 -> 0.12.2
Date: Sun, 04 Jan 2026 21:24:43 +0000
Message-ID: <428369.c3708439347@nixpkgs.nixlore.dev>
In-Reply-To: <428369@nixpkgs.nixlore.dev>
References: <428369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428369#issuecomment-3708439347
X-GitHub-Login: Danl2620
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidkern I'm porting some of your comment from your PR here.

It seems like the Tracy nix pkg devendoring status can be summarized by the following lists of vendored dependencies. Is this information correct?

**Likely can be devendored**

- zstd
- wayland-protocols
- nlohmann_json
- nativefiledialog-extended
- html-tidy (only used for LLM integration)

**Likely can't be easily devendored**

- usearch: _no nix package_ (only used for LLM integration)
- PPQSort: _no nix package_
- base64: _no nix package?_
- freetype: _nix package out of date_ -- Tracy uses VER-2-14-1 and nixpkgs is on VER-2-13-3.
- ImGui: _nix package out of date_ -- also Tracy uses a docking variant with upstream patches.
- Capstone: _nix package out of date_ -- Tracy uses 6.0.0-alpha5. @davidkern tried to use nixpkg's 5.0.3 but there are definitely API changes in 6.
