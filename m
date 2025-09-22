From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: patch for issue #434096
Date: Mon, 22 Sep 2025 07:18:02 +0000
Message-ID: <442479.c3317303357@nixpkgs.nixlore.dev>
In-Reply-To: <442479@nixpkgs.nixlore.dev>
References: <442479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442479#issuecomment-3317303357
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey-hey! Sorry for a delayed response.

- The cache situation is currently handled by creating a PR to target the `staging` branch (beware of mass pings if switching target, read more in the CONTRIBUTOR's guide)
- As a rule of thumb, a PR affecting 500+ "packages" is better sent to `staging`

Now, regarding your changes... I really wish `Nix` hadn't chosen to use spaces to join lists when exporting `env`. Newlines would have been so much less annoying. Unfortunately, it will probably never be worth changing, so the next frontier is `__structuredAttrs`.

Pre-processing lists on Nixpkgs side to export them newline-separated instead of space-separated is similarly retrograde: we should just build tools to finally allow `__structuredAttrs` by default. For example, instead of changing all these python packages to look for `CMAKE_FLAGS_NL` (making them aware of `cmakeFlags` environment was a hack in the first place), we could mark all those derivations `__structuredAttrs = true` and replace `environ["cmakeFlags"].split` with `json.load(...)["cmakeFlags"]`, and fix all the failures that come with it. Mind, there will also be failures coming from the fact that we abuse setup hooks to extend `cmakeFlagsArray`-the bash list, without reflecting it in JSON or in `cmakeFlags`...
