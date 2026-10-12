From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podman: remove runc from the default extraRuntimes list
Date: Mon, 12 Oct 2026 05:54:40 +0000
Message-ID: <506856.rc4245035366@nixpkgs.nixlore.dev>
In-Reply-To: <506856.patch.5dac5d6fbcb8@nixpkgs.nixlore.dev>
References: <506856@nixpkgs.nixlore.dev> <506856.patch.5dac5d6fbcb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506856#discussion_r4245035366
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/podman/default.nix b/nixos/tests/podman/default.nix
> @@ -119,47 +103,11 @@ import ../make-test-python.nix (
>            rootful.succeed("podman stop sleeping")
>            rootful.succeed("podman rm sleeping")
>  
> -      # now without installed runc
> -      with subtest("Run runc-less container as root with runc"):

This negative check is still useful against the default `rootful` node (e.g. after the "Run container as root with the default backend" subtest), so the test catches runc getting pulled in by default again. Matching the error also guards against the command failing for an unrelated reason:

```python
      with subtest("runc is not available by default"):
          rootful.succeed("tar cv --files-from /dev/null | podman import - scratchimg")
          out = rootful.fail(
              "podman run --runtime=runc -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg /bin/sleep 10 2>&1"
          )
          assert "requested OCI runtime runc is not available" in out, out
```
