From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Wed, 23 Jul 2025 23:50:10 +0000
Message-ID: <426401.c3111484835@nixpkgs.nixlore.dev>
In-Reply-To: <426401@nixpkgs.nixlore.dev>
References: <426401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426401#issuecomment-3111484835
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out, the very same error as with Arrow 21 crops up when using Arrow 19.
Given the overlapping issues of the *protobuf* bump in some dependencies as well as the *scipy* breakage it could be either of those, or another secret third issue that we just haven't seen due to the intermediate masking of the tests because of the failures.

If someone wants to bisect this, feel free, I'm out of spoons for the time being.
This snippet may help; basically replacing the `ceph.wait_until_succeeds("ceph -s | grep 'HEALTH_OK'")` calls in *nixos/tests/ceph-single-node-bluestore-dmcrypt.nix* with this will give you some usable output and shorter timeouts:

```python
try:
    ceph.wait_until_succeeds("ceph -s | grep 'HEALTH_OK'", 30)
except Exception as ex:
    print(ceph.succeed("ceph -s"))
    raise ex
```
