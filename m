From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Fri, 27 Mar 2026 09:23:05 +0000
Message-ID: <500271.c4141250240@nixpkgs.nixlore.dev>
In-Reply-To: <500271@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#issuecomment-4141250240
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with `sieve_script_bin_path` being set to `"${baseDir}/sieve/%{user|username|lower}"` (the default) I'm seeing the following:
```
lmtp(jasper@jappie.dev)<631628><jZNLHk84xGlMowkAwE6B2w>: Error: sieve: file storage: mkdir_parents_chgrp(/run/dovecot2/sieve/jasper) failed: Permission denied (euid=986(dovemail) egid=985(dovemail) missing +w perm: /run/dovecot2, dir owned by 0:0 mode=0755)
```
`/run/dovecot2` is owned by root:
```
drwxr-xr-x 9 root root 760 Mar 19 22:22 /run/dovecot2/
```
This is not a hard error (mail still gets delivered), but I think it means that sieve scripts get re-compiled for every incoming email. Should we opt for a different default location that is writable for `dovemail` or maybe run something like `mkdir -p $sieve_script_bin_path` in a preStart?
