From: "tzbits" <tzbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Google Chrome complains that its SUID sandbox isn't configured correctly
Date: Fri, 30 May 2025 13:22:20 +0000
Message-ID: <89599.c2922388555@nixpkgs.nixlore.dev>
In-Reply-To: <89599@nixpkgs.nixlore.dev>
References: <89599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89599#issuecomment-2922388555
X-GitHub-Login: tzbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another option is to use AppArmor with a permissive config. Here's one for chromium:
```
$ cat nix.store.chromium 
abi <abi/4.0>,
include <tunables/global>

# Profile for Nix-installed Chromium
# The 'flags=(unconfined)' effectively makes this profile a named placeholder
# that allows everything, but importantly enables user namespaces.
profile nix_chromium /nix/store/**/bin/chromium-browser flags=(unconfined) {
  userns,
}
```
