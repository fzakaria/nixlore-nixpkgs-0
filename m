From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: trufflehog: fails to run analyze
Date: Mon, 13 Apr 2026 21:28:01 +0000
Message-ID: <509527.c4239751031@nixpkgs.nixlore.dev>
In-Reply-To: <509527@nixpkgs.nixlore.dev>
References: <509527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509527#issuecomment-4239751031
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm the behavior it seems like its the order in which were passing `--no-update` (before the sub command):

```
$ cat /nix/store/zxqrvnvc7m2ir5lk8xcn4rvlc5dvhqbc-trufflehog-3.93.8/bin/trufflehog
#! /nix/store/2hjsch59amjs3nbgh7ahcfzm2bfwl8zi-bash-5.3p9/bin/bash -e
exec -a "$0" "/nix/store/zxqrvnvc7m2ir5lk8xcn4rvlc5dvhqbc-trufflehog-3.93.8/bin/.trufflehog-wrapped"  --no-update "$@"
```

If we flip it around to something like:

```
exec -a "$0" "/nix/store/zxqrvnvc7m2ir5lk8xcn4rvlc5dvhqbc-trufflehog-3.93.8/bin/.trufflehog-wrapped"  "$@" --no-update
```

seems to work as expected:

```
/nix/store/zxqrvnvc7m2ir5lk8xcn4rvlc5dvhqbc-trufflehog-3.93.8/bin/.trufflehog-wrapped analyze github --no-update
     Configuring github analyzer

    Secret*
    >

    Log file
    Log HTTP requests that analysis performs to this file
    >


    ⚠️   Running TruffleHog Analyze will send a lot of requests ⚠️

    🚧 Please confirm you have permission to run TruffleHog Analyze against this secret 🚧

    Run TruffleHog Analyze
```

Alternatively, we can remove the `--no-update` wrapping but we'll then start seeing the following in the logs with you run some portion of the tool:

```
2026-04-13T21:25:31Z    error   trufflehog      error occurred with trufflehog updater 🐷       {"error": "cannot move binary (exit status 1)"}
```
