From: "ashisgreat22" <ashisgreat22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] helium: init at 0.20.3
Date: Mon, 11 May 2026 19:31:52 +0000
Message-ID: <498572.c4424216257@nixpkgs.nixlore.dev>
In-Reply-To: <498572@nixpkgs.nixlore.dev>
References: <498572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498572#issuecomment-4424216257
X-GitHub-Login: ashisgreat22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Been building Helium from source in a standalone flake and ran into a few things that might help here:

**Missing build steps**

Helium's build needs more than `name_substitution`, `helium_version`, and `replace_resources`. The full sequence from upstream:

- `i18n_apply.py` — applies translated Helium strings (.xtb files)
- `generate_resources.py` — produces scaled product logos from the resource manifest
- `domain_substitution.py` should use Helium's own domain lists, not just ungoogled's (Helium extends them with additional entries)

Without these I was getting fallback Chromium branding in some locales and missing icons.

**Desktop entry / URI scheme**

Using `x-scheme-handler/helium;` instead of `x-scheme-handler/chromium;` and hardcoding `helium` in the desktop template avoids the icon/launcher issues people reported.

**Extra GN flags from `flags.linux.gn`**

Helium ships Linux-specific flags beyond what ungoogled has:

```toml
use_kerberos = false
use_vaapi = true
fatal_linker_warnings = false
use_sysroot = false
use_system_libffi = true
blink_enable_generated_code_formatting = false
```

Reference build with all of the above applied is [here](https://github.com/penal-colony/helium-nix) if useful. Happy to open a PR against your branch if that's easier.
