From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpz: init at 2.1.1
Date: Sun, 26 Jul 2026 13:17:59 +0000
Message-ID: <545358.c5083639809@nixpkgs.nixlore.dev>
In-Reply-To: <545358@nixpkgs.nixlore.dev>
References: <545358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545358#issuecomment-5083639809
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Quick note: your PR title and commit message incorrectly say "2.2.2" instead of "2.1.1".)

I debugged this with Claude; looks like on `aarch64-darwin` there are compiler errors saying [`unknown type name 'locale_t'`](https://github.com/olegantonyan/mpz/blob/2.1.1/3rdparty/libmpdclient-2.26/src/player.c#L206), which can be fixed by including `<xlocale.h>`. On Linux, it just happens to already be provided by `<locale.h>`.

Expand this for an `npb` report with a concrete patch.
## [`npb`](https://github.com/samestep/npb/tree/69cd9a39fc635def51e8ab438d146086b45fc2a6) · a4d98e40c78ec6cb9729f8e8bb66d822db37a074 → 1d0932633c19caaac1bb660b36308af981e2fcf1\*

Expand this for a reproducible command.
```sh
npb --base a4d98e40c78ec6cb9729f8e8bb66d822db37a074 --head 1d0932633c19caaac1bb660b36308af981e2fcf1 --patch /dev/stdin -s x86_64-linux -s aarch64-linux -s aarch64-darwin <<'PATCH'
diff --git a/pkgs/by-name/mp/mpz/package.nix b/pkgs/by-name/mp/mpz/package.nix
index 9c5f7ee2ce4d..6032f8d95e61 100644
--- a/pkgs/by-name/mp/mpz/package.nix
+++ b/pkgs/by-name/mp/mpz/package.nix
@@ -29,6 +29,13 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.qtsvg
   ];
 
+  # The vendored libmpdclient fork's player.c uses newlocale/uselocale/freelocale
+  # (guarded by HAVE_USELOCALE) but only includes <locale.h>. On darwin those
+  # xlocale symbols live in <xlocale.h>, and the macOS 14 SDK's <locale.h> no
+  # longer pulls it in (unlike older SDKs), so clang errors with "unknown type
+  # name 'locale_t'". Force-include <xlocale.h> on darwin to expose them.
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-include xlocale.h";
+
   meta = {
     description = "Folder player for big local music collections";
     homepage = "https://github.com/olegantonyan/mpz";
PATCH
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

➖ → ✅ · 1 package
- `mpz`

### `aarch64-linux`

➖ → ✅ · 1 package
- `mpz`

### `aarch64-darwin`

➖ → ✅ · 1 package
- `mpz`
