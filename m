From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: displaycal: Python-related failure when starting calibration.
Date: Thu, 02 Oct 2025 18:25:27 +0000
Message-ID: <448007.c3362455928@nixpkgs.nixlore.dev>
In-Reply-To: <448007@nixpkgs.nixlore.dev>
References: <448007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448007#issuecomment-3362455928
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird. I coincidentally ran DisplayCAL with a ColorMunki on unstable today without issue. Python packages like to break in Nixpkgs (& in general). Looks like some sort of syntax change. I would first try pinning unstable & overlaying its DisplayCAL (note that unstable is running a newer, non-backported version as well).

```console
$ nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.49, NixOS, 25.11 (Xantusia), 25.11.20250928.e9f00bd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/jc3mfa7ybzh32bkvdj5xiib1vkx8jy6x-source`
```
