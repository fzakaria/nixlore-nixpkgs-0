From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to add a python package 25.05
Date: Wed, 30 Jul 2025 07:11:21 +0000
Message-ID: <429300.c3135119178@nixpkgs.nixlore.dev>
In-Reply-To: <429300@nixpkgs.nixlore.dev>
References: <429300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429300#issuecomment-3135119178
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`$ cat flake.nix`:
```nix
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs";
    flake-utils.url = "github:numtide/flake-utils";
  };
  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = import nixpkgs { inherit system; };

        empty-file = pkgs.callPackage ./empty-file.nix { };
        file-checker = pkgs.callPackage ./file-checker.nix { inherit empty-file; };
      in
      {
        packages = {
          inherit empty-file file-checker;
          default = file-checker;
        };
      }
    );
}
```
`$ cat empty-file.nix`:
```nix
{ stdenv }:

stdenv.mkDerivation {
  pname = "empty-file";
  version = "1.0.0";

  dontUnpack = true;

  installPhase = ''
    runHook preInstall
    mkdir -p $out
    touch $out/empty
    runHook postInstall
  '';
}
```
`$ cat file-checker.nix`
```nix
{ writeShellScript, empty-file }:

writeShellScript "file-checker" ''
  if [ -f ${empty-file}/empty ]; then
    echo "File exists at: ${empty-file}/empty"
  fi
''
```
`$ nix build --extra-experimental-features 'nix-command flakes'`
```
$ ./result 
File exists at: /nix/store/105iy4an95j74njhl636y4pkw46c2f9j-empty-file-1.0.0/empty
```

>Did you answer a question and then delete your account?

:)

You ain't getting away using NixOS proficiently without learning the nix programming language and knowing what is happening in the nix ecosystem(tho llms might help sometimes)

![Image](https://github.com/user-attachments/assets/e1eec82f-4a39-4165-93b2-be083b48a95b)
