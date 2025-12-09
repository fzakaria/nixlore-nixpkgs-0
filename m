From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: utils.escapeSystemdExecArgs escapes systemd magic placeholders
Date: Tue, 09 Dec 2025 14:39:36 +0000
Message-ID: <425577.c3632606389@nixpkgs.nixlore.dev>
In-Reply-To: <425577@nixpkgs.nixlore.dev>
References: <425577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425577#issuecomment-3632606389
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that it's in general not a very useful function...  Maybe we should just remove it.    Or at least it should only escape env vars but not specifiers. Though you can already disable env vars escaping at the systemd level.

Mirroring the behaviour of systemd-run:
`systemd-run` has an option to disable env var expansion;   but it doesn't have an option to disable specifier expansion. 

Similarly you can completely disable env var expansion with `ExecStartPre=:my-service`
Similarly, you can use `Environment=` as a way to pass in untrusted input as it also doesn't do env var expansion. But it always does specifier expansion.

```
my-nix-string = "$VARS $that $should $NOT be interpeted  %d is interpreted though";
systemd.serviceConfig.Environment =  ["EXTRA_ARGS=${my-nix-string}"];
systemd.serviceConfig.ExecStart = "my-service  $EXTRA_ARGS";
```

Specifier expansion always happens. Both in `Exec` as well as `Environment`
