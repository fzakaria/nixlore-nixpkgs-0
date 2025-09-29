From: "tnytown" <tnytown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.build123d: init at 0.10.0
Date: Mon, 29 Sep 2025 05:54:26 +0000
Message-ID: <433247.c3345100750@nixpkgs.nixlore.dev>
In-Reply-To: <433247@nixpkgs.nixlore.dev>
References: <433247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433247#issuecomment-3345100750
X-GitHub-Login: tnytown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > In fact, since cadquery-ocp vendors the headers of the OCCT version it's designed to build against, it's using the 7.9 interface with the 7.8 library.
> 
> Can we replace the cadquery vendered occt's headers with the nixpkgs's one c.f. https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=python-ocp#n107
> 
> So we can use the cadquery-ocp 7.9 branch with fetching submodule pywrap, no more splited source.

Maybe? I think in that case we would have to investigate how the config in the new branch interacts with older headers. Then we need to do more work to validate that the build succeeds and doesn't produce undesirable side effects.

I'm of the opinion that the current `pywrap` situation is a long-term undesirable hack, but it does work. The only maintenance burden that would come with it, IMO, is when we bump to 7.9. At that point, we just drop the big `CMakeLists.txt` patch and the `pywrap` fetch. If you'd rather take a different approach, I think we should try your earlier suggestion of (1) packaging `opencascade-occt_7_9`; (2) packaging `cadquery-ocp` 7.9 with the minimal config patching necessary for the Darwin build; and (3) modifying `build123d` to accept `cadquery-ocp` 7.9 with `pythonRelaxDeps`.
