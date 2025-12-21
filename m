From: "srghma" <srghma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agevault: init at 1.1.1
Date: Sun, 21 Dec 2025 08:08:07 +0000
Message-ID: <459756.rc2637667371@nixpkgs.nixlore.dev>
In-Reply-To: <459756.rc2506939247@nixpkgs.nixlore.dev>
References: <459756@nixpkgs.nixlore.dev> <459756.rc2506939247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459756#discussion_r2637667371
X-GitHub-Login: srghma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ag/agevault/package.nix b/pkgs/by-name/ag/agevault/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "agevault";
> +  version = "1.1.1";
> +
> +  src = fetchurl {
> +    url = "https://github.com/ndavd/agevault/releases/download/v${version}/agevault_${version}_linux_amd64.tar.gz";

I couldnt manage, some errors if I do

```
{
  lib,
  buildGoModule,
  fetchFromGitHub,
}:
buildGoModule rec {
  pname = "agevault";
  version = "1.1.1";

  src = fetchFromGitHub {
    owner = "ndavd";
    repo = "agevault";
    rev = "v${version}";
    hash = "sha256-1ywpjb25cacja71jjyhwnzw6cf3cz64k63yn4v72srjz623pzfvz";
  };

  vendorHash = "sha256-ABBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBB=";

  ldflags = [
    "-s"
    "-w"
  ];

  doCheck = true;

  doInstallCheck = true;
  installCheckPhase = ''
    runHook preInstallCheck

    $out/bin/agevault --help > /dev/null

    runHook postInstallCheck
  '';

  meta = with lib; {
    description = "Directory encryption tool using age file encryption";
    longDescription = ''
      agevault is a directory encryption tool using age file encryption.
      It locks/unlocks a vault (directory) with a passphrase-protected
      identity file. Like age, it features no config options, allowing
      for a straightforward secure flow.
    '';
    homepage = "https://github.com/ndavd/agevault";
    changelog = "https://github.com/ndavd/agevault/releases/tag/v${version}";
    license = licenses.mit;
    maintainers = with maintainers; [ srghma ];
    mainProgram = "agevault";
    platforms = platforms.unix;
  };
}
```

whatever
