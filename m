From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gwenhywfar,libchipcard,aqbanking: migrate to by-name, add updateScript
Date: Fri, 08 May 2026 10:36:03 +0000
Message-ID: <517721.rc3208089297@nixpkgs.nixlore.dev>
In-Reply-To: <517721.patch.7eed9ff15da6@nixpkgs.nixlore.dev>
References: <517721@nixpkgs.nixlore.dev> <517721.patch.7eed9ff15da6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517721#discussion_r3208089297
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aq/aqbanking/package.nix b/pkgs/by-name/aq/aqbanking/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +    url = "https://www.aquamaniac.de/rdm/attachments/download/${releaseId}/aqbanking-${version}.tar.gz";
> +    hash = "sha256-ELFMktdv8TZS4AtcSWABYB8NlGXFrLGxtoLUUQIkBuw=";
> +  };
> +
> +  passthru = {
> +    updateScript = writeScript "update-aqbanking" ''
> +      #!/usr/bin/env nix-shell
> +      #!nix-shell -i bash -p curl pcre2 gnused coreutils common-updater-scripts

I'd use 'gnugrep` here since we already use `grep` here (and thus imply it being there on the system) because it has PCRE mode:

```suggestion
      #!nix-shell -i bash -p curl gnugrep gnused coreutils common-updater-scripts
```
