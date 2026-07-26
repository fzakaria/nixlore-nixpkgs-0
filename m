From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: niri
Date: Sun, 26 Jul 2026 15:12:05 +0000
Message-ID: <545976.c5084074580@nixpkgs.nixlore.dev>
In-Reply-To: <545976@nixpkgs.nixlore.dev>
References: <545976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545976#issuecomment-5084074580
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround:
```nix
niri.override {
  libdisplay-info = libdisplay-info.overrideAttrs (finalAttrs: {
    version = "0.3.0";
    src = fetchFromGitLab {
      domain = "gitlab.freedesktop.org";
      owner = "emersion";
      repo = "libdisplay-info";
      rev = finalAttrs.version;
      sha256 = "sha256-nXf2KGovNKvcchlHlzKBkAOeySMJXgxMpbi5z9gLrdc=";
    };
  });
};
```
