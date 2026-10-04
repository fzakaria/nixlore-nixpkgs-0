From: "novalkun" <novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {samply, jotdown, typical, skate, python-launcher}: adopt
Date: Sun, 04 Oct 2026 22:38:00 +0000
Message-ID: <565527.c5985219137@nixpkgs.nixlore.dev>
In-Reply-To: <565527@nixpkgs.nixlore.dev>
References: <565527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565527#issuecomment-5985219137
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> 
>   skate> Running phase: installCheckPhase
>   skate> Executing versionCheckPhase
>   skate> Did not find version 1.1.0 in the output of the command /nix/store/4p8kdh7q4jgcvv8mmgz4kzn7zp9f79ya-skate-1.1.0/bin/skate --version
>   skate> skate version unknown (built from source)
>   skate> Did not find version 1.1.0 in the output of the command /nix/store/4p8kdh7q4jgcvv8mmgz4kzn7zp9f79ya-skate-1.1.0/bin/skate --help
>   skate> 
>   skate>   Skate, a personal key value store.
>   skate> 
>   skate>   USAGE
>   skate> 
>   skate>     skate [command] [--flags]
>   skate> 
>   skate>   COMMANDS
>   skate> 
>     completion [command]     Generate the autocompletion script for the specified shell
>   skate>     delete KEY [@DB]         Delete a key with an optional @ db.
>   skate>     delete-db [@DB]          Delete a database
>   skate>     get KEY [@DB] [--flags]  Get a value for a key with an optional @ db.
>   skate>     help [command]           Help about any command
>   skate>     list [@DB] [--flags]     List key value pairs with an optional @ db.
>   skate>     list-dbs                 List databases.
>   skate>     set KEY [@DB] [VALUE]    Set a value for a key with an optional @ db. If VALUE is omitted, read value from the standard input.
>   skate> 
>   skate>   FLAGS
>   skate> 
>   skate>     -h --help                Help for skate
>   skate>     --store                  Path to the Skate store (defaults to SKATE_STORE or the user data directory)
>   skate>     -v --version             Version for skate
> ```

Thanks, the skate failure came from the versionCheckHook the previous revision added — skate reports "version unknown (built from source)", so the check failed. I removed it and refreshed the branch on current master (skate is 1.1.0 there); the bot review should be green now.
