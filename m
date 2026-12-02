From: "Jeremy Fleischman" <me@jfly.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.avahi: fix build
Date: Wed, 02 Dec 2026 10:15:53 +0000
Message-ID: <596538.patch.c0ab872f6377@nixpkgs.nixlore.dev>
In-Reply-To: <596538@nixpkgs.nixlore.dev>
References: <596538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596538/commits/c0ab872f63771bdeff65308a0a93bfa0456b3e2e
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We recently enabled `strictDeps` for `avahi`:
<https://github.com/nixos/nixpkgs/commit/a73df21840ab>, which causes the
`python3Packages.avahi` build to fail:

```console
$ nix-build -A python3Packages.avahi
...
checking for  libdaemon >= 0.14 ... yes
checking for a Python interpreter with version >= 2.6... none
configure: error: no suitable Python interpreter found
error: Cannot build '/nix/store/nqvw4dik1fg118qpzji5wmflam156cs9-avahi-0.8.drv'.
```

I guess we need python at build time, and with `strictDeps = true`,
adding it to `propagatedBuildInputs` isn't enough to make it available
at build time. So, I've added it to `nativeBuildInputs` as well.

Full disclosure: I haven't actually tested this for correctness other
than confirming that the build now succeeds. I also haven't checked if
cross compilation works with this package. Justification: it is quite
late, and I figure this is basically just a targeted revert of the
`strictDeps = true;` we recently added.
---
 pkgs/by-name/av/avahi/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/av/avahi/package.nix b/pkgs/by-name/av/avahi/package.nix
index fbe367eaa577..c5524e9dfdcb 100644
--- a/pkgs/by-name/av/avahi/package.nix
+++ b/pkgs/by-name/av/avahi/package.nix
@@ -204,6 +204,9 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals glibSupport [
     glib
+  ]
+  ++ lib.optionals withPython [
+    python
   ];
 
   buildInputs = [
