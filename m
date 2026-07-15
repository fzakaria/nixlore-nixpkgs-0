From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Wed, 15 Jul 2026 13:24:07 +0000
Message-ID: <542206.c4981075375@nixpkgs.nixlore.dev>
In-Reply-To: <542206@nixpkgs.nixlore.dev>
References: <542206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542206#issuecomment-4981075375
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick fix ([may or may not build successfully](https://hydra.cloud.bsocat.net/build/1255502)) overlay for anyone in need of a quick fix (i.e. *samba4Full* people):

```nix
# horrible formatting is optional, the code will also work if you make it look okay
final: prev:
{
  ceph = (prev.ceph.overrideScope (_: prev:
  {
    # not sure if needed or effective
    arrow-cpp = null;
    ceph = prev.ceph.overrideAttrs ({ cmakeFlags ? [], ... }: { cmakeFlags = cmakeFlags ++
    [
      (final.lib.cmakeBool "WITH_RADOSGW_SELECT_PARQUET" false)
      (final.lib.cmakeBool "WITH_RADOSGW_ARROW_FLIGHT" false)
    ]; });
  })).ceph;
}
```
