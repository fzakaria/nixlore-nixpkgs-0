From: "Qubasa" <Qubasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Sat, 22 Aug 2026 16:12:18 +0000
Message-ID: <547171.rc3836443075@nixpkgs.nixlore.dev>
In-Reply-To: <547171.rc3821129887@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev> <547171.rc3821129887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#discussion_r3836443075
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/generate.py b/pkgs/by-name/ni/nixos-secrets/src/nixos_secrets/generate.py
> @@ -0,0 +1,153 @@
> [...]
> +                    run_prompt(config, prompt, prompt_dir / prompt.name)
> +            else:
> +                print(f"- Skipping '{prompt.name}'")
> +
> +        for entry in order:
> +            in_dir = temp / "generators" / entry / "in"
> +            os.makedirs(in_dir)
> +

> > I think the issue is trying to separate the cli and the backend, the cli should be the backend, and the only interface is the generator declaration. If the cli is the backend we could use python [[contextmanagers](https://docs.python.org/3/library/contextlib.html) for example and have propper rollback.
> 
> The whole point of the interface is that people need/want to store their secrets in widely different ways: encrypted files on the same system, entries in secret service running on a remote server, secrets inside an existing password manager, etc. Making the CLI the "backend" would mean choosing a single such way and calling it a day.
> 
> I think if we really want to do something about this issue, we could consider some setup where each stored secret has some sort of fingerprint (which the backend keeps track of) which we can use to detect things that need rebuilding. It's sort of late now so I won't think about it more than the above, but tacking something akin to this onto the backend system is (I assume) not impossible. In particular, I think we can get away with not having rollbacks as long as we come up with a consistent way to detect stale secrets that need regeneration.
> 
> I'll try to bring this up during the next meeting.

not necessarily, it would mean this PR would only contain the generator definitions in NixOS, and everyone else can build their cli around it.
