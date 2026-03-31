From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 389-ds-base: 389-ds-base: remote code execution and denial of service via heap buffer overflow
Date: Tue, 31 Mar 2026 07:29:35 +0000
Message-ID: <493825.c4160524665@nixpkgs.nixlore.dev>
In-Reply-To: <493825@nixpkgs.nixlore.dev>
References: <493825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493825#issuecomment-4160524665
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if anyone cares to tackle this, quick notes on getting the package building again:
1. current package doesn't build because afaict `preBuild = "ln -s ${finalAttrs.cargoDeps} ./vendor"` no longer works. `${finalAttrs.cargoDeps}/source-registry-0` fixes it but I assume there may be a more correct approach or var to use here (or the channel was just broken?) idk I didn't look
2. updating to 3.1.4 introduces a dependency on nss pk11wrap as part of [dyncert things](https://github.com/389ds/389-ds-base/pull/7117) which means either `.override { nss = pkgs.nss_latest; }` (and `s/nss3/nss/` the include path?), or just for reference if one doesn't care... (not recommended?)
```nix
{
  patches = singleton (fetchpatch {
      url = "https://github.com/389ds/389-ds-base/pull/7117.diff";
      hash = "sha256-CpJbw4fzQpHbed/znsYrBEF3mhdFixohOJJArSoGLFU=";
      revert = true;
      includes = [
        "ldap/servers/slapd/ssl.c"
        "Makefile.am"
        "ldap/servers/slapd/mapping_tree.c"
      ];
  });
}
```
3. the CVE fix is part of the 3.1 tree but doesn't appear to be in a release yet? so I just built head rather than cherry-picking, and also didn't bother checking on 3.2 yet
