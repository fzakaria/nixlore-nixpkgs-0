From: "Th1nkK1D" <Th1nkK1D@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ark: init wrapper
Date: Thu, 06 Aug 2026 14:46:19 +0000
Message-ID: <471079.c5206301949@nixpkgs.nixlore.dev>
In-Reply-To: <471079@nixpkgs.nixlore.dev>
References: <471079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471079#issuecomment-5206301949
X-GitHub-Login: Th1nkK1D
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure I understand the purpose of this PR, although I'm not sure why existing Nixpkgs has separate R and rWrapper either :P.

Well, this PR was the first attempt to package Ark on Nix, plus a wrapper to make it discover installed R Packages and work with any Jupyter client, such as Zed Editor REPL. Same pattern with other R related packages, like [R](https://github.com/NixOS/nixpkgs/blob/62fcafec2b30e911295150a2242c767f83d698d8/pkgs/development/r-modules/wrapper.nix) and [Radian](https://github.com/NixOS/nixpkgs/blob/62fcafec2b30e911295150a2242c767f83d698d8/pkgs/development/r-modules/wrapper-radian.nix), it does not discover installed packages on original binary. I'm new to Nix, so I can't explain why they choose wrapper way either.

But maybe because I'm a new contributor, it took almost a year to gain enough attention. Since your PR landed first, I remove redundant Ark packaging from this PR, but still I couldn't figure out how to config your packaged version of Arc together with installed R packages and Zed. With this PR wrapper implementation, it does prefix packages path and also building kernel spec that can be set on session variable with NixOS configuration, and any Jupyter supported editor can pick it up.

```
environment.sessionVariables.JUPYTER_PATH = [ "${pkgs.arkWrapped}/share" ];
```

> It seems to me that if setting R_HOME and R_LIBS_SITE is a generally useful thing to do, then we should just do that in the main ark derivation. We already have a wrapProgram in there where it could go.

Well, if we can make it work in your package, or maybe it's already work, but I can't figure out yet, then I don't really mind closing this PR. In the case that we don't need to follow how R ecosystem was currently packaged.
