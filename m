From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] serverpod_cli: init at 3.3.1
Date: Fri, 13 Feb 2026 14:30:02 +0000
Message-ID: <487828.rc2804509721@nixpkgs.nixlore.dev>
In-Reply-To: <487828.patch.edb06beb6ea3@nixpkgs.nixlore.dev>
References: <487828@nixpkgs.nixlore.dev> <487828.patch.edb06beb6ea3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487828#discussion_r2804509721
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/serverpod_cli/package.nix b/pkgs/by-name/se/serverpod_cli/package.nix

```suggestion
  meta = {
    description = "Command line tools for Serverpod";
    longDescription = ''
      Serverpod is a next-generation app and web server,
      built for the Flutter community.
      It allows you to write your server-side code in Dart,
      automatically generate your APIs, and hook up your
      database with minimal effort. Serverpod is open-source,
      and you can host your server anywhere.
    '';
    homepage = "https://serverpod.dev";
    changelog = "https://raw.githubusercontent.com/serverpod/serverpod/${finalAttrs.version}/CHANGELOG.md";
    license = lib.licenses.bsd3;
    maintainers = with lib.maintainers; [ KristijanZic ];
    mainProgram = "serverpod";
  };
```

1. Please stop using `with lib;` and use lib seperately instead for each meta, for more info please see https://github.com/NixOS/nixpkgs/issues/371862 
2. use `finalAttrs` from above in version.
3. Meta is preferred to be formatted like in the meta chapter in stdenv.
