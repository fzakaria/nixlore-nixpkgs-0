From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/authelia: All secrets are globally readable in nix store
Date: Sat, 04 Jul 2026 12:12:25 +0000
Message-ID: <538350.c4881951146@nixpkgs.nixlore.dev>
In-Reply-To: <538350@nixpkgs.nixlore.dev>
References: <538350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538350#issuecomment-4881951146
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kevinholtkamp 

When you do `... = /some/path/to/a/file`, it will read the contents of `/some/path/to/a/file` when building your configuration and put it into the nix store.
This is not something that the authelia module does in particular but a nix thing.

To handle secrets in modules, you would want to pass paths as string (i.e. `... = "/some/path/to/a/file"`): this will only put the path into the nix store, and the file contents will be read at runtime (assuming that the file exists at runtime).

You will probably want to use utilities such as [agenix](https://github.com/ryantm/agenix), [sops-nix](https://github.com/Mic92/sops-nix) or another alternative to handle your secrets.

For example with agenix:
```nix
secrets = {
  jwtSecretFile = config.age.secrets."authelia-main/jwt".path;
  storageEncryptionKeyFile = config.age.secrets."authelia-main/storage-encrypt".path;
  sessionSecretFile = config.age.secrets."authelia-main/session-secret".path;
};
```
