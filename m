From: "fschoenfeldt" <fschoenfeldt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.azure-mgmt-storage: 24.0.1 -> 25.3.0
Date: Thu, 27 Aug 2026 13:28:46 +0000
Message-ID: <524114.c5439832678@nixpkgs.nixlore.dev>
In-Reply-To: <524114@nixpkgs.nixlore.dev>
References: <524114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524114#issuecomment-5439832678
X-GitHub-Login: fschoenfeldt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@olcai @mwilsoncoding

This PR fixes a real breakage in `azure-cli`, which might help prioritise it.

`azure-cli` 2.89.1 declares `Requires-Dist: azure-mgmt-storage==25.0.0`, but
`pkgs/by-name/az/azure-cli/package.nix` lists `azure-mgmt-storage` without a
version constraint, so it resolves to the 24.0.1 currently in nixpkgs.

The field was renamed between those versions:

- 24.0.1 — `_attribute_map = { "keys": {"key": "keys", ...} }`
- 25.0.0 / 25.1.0 — `keys_property: Optional[list[...]] = rest_field(name="keys", ...)`

`azure-cli` reads the 25.x name in
`azure/cli/command_modules/storage/_validators.py:43`:

    return scf.storage_accounts.list_keys(rg, account_name, logging_enable=False).keys_property[0].value

With 24.0.1 this raises `AttributeError`, which `az` catches and reports only as a
warning — and then issues the request *unauthenticated*:

    WARNING: Skip querying account key due to failure:
    'StorageAccountListKeysResult' object has no attribute 'keys_property'
    ERROR: Server failed to authenticate the request.
    ErrorCode:NoAuthenticationInformation

So every `az storage` command that relies on implicit account-key lookup fails, and
the error looks like missing RBAC permissions rather than a packaging problem, which
makes it hard to diagnose. Repro on a storage account you can `listKeys` on:

    az storage blob list --account-name <acc> --container-name <container> --auth-mode key

Related: #543923 is the same class of bug for `azure-storage-blob` (12.28 vs the
required 12.29). Both stem from the dependency list in `package.nix` being copied
by hand from azure-cli 2.77.0 while the package now builds 2.89.1.
