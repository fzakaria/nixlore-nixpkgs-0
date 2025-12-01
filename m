From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresqlPackages.postgis: cannot upgrade from older versions
Date: Mon, 01 Dec 2025 09:00:09 +0000
Message-ID: <466292.c3595366496@nixpkgs.nixlore.dev>
In-Reply-To: <466292@nixpkgs.nixlore.dev>
References: <466292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466292#issuecomment-3595366496
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: for the sake of completeness, for any other platform I think you can also use the `postgis` script that gets installed in `<build>/bin` to upgrade your cluster even without those scripts... You can also use this tool to generate the upgrade script you need.

On Nixos:

- the script is currently broken (it's not packaged correctly)
- the `install-extension-upgrades` subcommand would never work anyway (it tries to write in the readonly nix store)

We should probably fix this packaging anyway, for the sake of the other midly useful subcommands, but that would mean patching it so that this `install-extension-upgrades` fails with a good error message... If you ask me, it's hardly worth the effort, especially considering that it's the first time in 9 years of developing, installing, administering and training people on postgis that I even hear about this script 😆
