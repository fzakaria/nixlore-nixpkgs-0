From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/borgbackup: Add option createCommand
Date: Mon, 03 Nov 2025 20:52:18 +0000
Message-ID: <456803.c3482554624@nixpkgs.nixlore.dev>
In-Reply-To: <456803@nixpkgs.nixlore.dev>
References: <456803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456803#issuecomment-3482554624
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps instead of specifying the intent of dump command, we should have an option that determins what happens after the dump command?

For example:

```nix
{
  createCommand = lib.mkOption {
    description = ''
      Borg command to execute on creation. The default (`create`) will create a regular Borg archive, whereas `import-tar` can be used in conjunction with `dumpCommand` to produce and then store a tar file in a Borg repository.
    '';
    type = with lib.types.enum ["create" "import-tar"];
    default = "create";
    example = "import-tar";
  };
}
```

The description could probably use a better explanation, but I think something like that might make more sense.
