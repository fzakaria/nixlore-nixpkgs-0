From: "langfingaz" <langfingaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/syncthing: 25.11 database migration race condition
Date: Wed, 03 Dec 2025 12:32:27 +0000
Message-ID: <465573.c3606644267@nixpkgs.nixlore.dev>
In-Reply-To: <465573@nixpkgs.nixlore.dev>
References: <465573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465573#issuecomment-3606644267
X-GitHub-Login: langfingaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for sharing your script. I changed the `API_KEY` line to use the `configDir` option. With that it worked for me as well.

```shell
API_KEY=$(${pkgs.libxml2}/bin/xmllint --xpath 'string(configuration/gui/apikey)' ${config.services.syncthing.configDir}/config.xml)

```
