From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chipsec: 1.10.6 -> 1.13.17
Date: Thu, 20 Nov 2025 06:30:31 +0000
Message-ID: <454660.rc2544523054@nixpkgs.nixlore.dev>
In-Reply-To: <454660.rc2542999063@nixpkgs.nixlore.dev>
References: <454660@nixpkgs.nixlore.dev> <454660.rc2542999063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454660#discussion_r2544523054
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/chipsec/default.nix b/pkgs/tools/security/chipsec/default.nix

This said, I get an error if I run the `spi info` command again:

```
ERROR: Exception occurred during import of tpm_cmd: 'No module named 'chipsec.library.tpm'
```

So apparently the `chipsec/library/tpm` folder needs to be copied to the output as well?

```nix
  postInstall = lib.optionalString withDriver ''
    # ...

    cp -R chipsec/library/tpm $out/${python3.pkgs.python.sitePackages}/chipsec/library/tpm
  '';
```
