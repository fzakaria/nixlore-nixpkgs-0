From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Reapply "stdenv: Add CPE fields to meta"
Date: Sun, 09 Nov 2025 07:37:44 +0000
Message-ID: <439074.c3507626572@nixpkgs.nixlore.dev>
In-Reply-To: <439074@nixpkgs.nixlore.dev>
References: <439074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439074#issuecomment-3507626572
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the entire design looks problematic. But I'll mention a few specific instances of why this should be reverted.

```nix
*/
tryCPEPatchVersionInUpdateWithVendor =
  vendor: version:
  let
    regex = "([0-9]+\\.[0-9]+)\\.([0-9]+)";
    # we have to call toString here in case version is an attrset with __toString attribute
    versionMatch = builtins.match regex (toString version);
  in
  if versionMatch == null then
    {
      success = false;
      error = "version ${version} doesn't match regex `${regex}`";
    }
  else
    {
      success = true;
      value = {
        inherit vendor;
        version = elemAt versionMatch 0;
        update = elemAt versionMatch 1;
      };
    };
```
This is going to cause a lot of intermediate attribute sets to be allocated and is going to be another instance of https://github.com/NixOS/nixpkgs/pull/269637.

```nix
defaultCPEParts = {
  part = "a";
  #vendor = null;
  ${if attrs ? pname then "product" else null} = attrs.pname;
  #version = null;
  #update = null;
  edition = "*";
  sw_edition = "*";
  target_sw = "*";
  target_hw = "*";
  language = "*";
  other = "*";
};
```
needs to be moved up in scope to not re-allocate for the same attrset on every invocation.

These design issues don't surface in benchmarks yet because this feature is barely used.
