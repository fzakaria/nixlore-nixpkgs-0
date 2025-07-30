From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve `security.audit{,d}`
Date: Wed, 30 Jul 2025 14:20:38 +0000
Message-ID: <429553.c3136580146@nixpkgs.nixlore.dev>
In-Reply-To: <429553@nixpkgs.nixlore.dev>
References: <429553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429553#issuecomment-3136580146
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So uh, something is very wrong. 
[audit-test.log](https://github.com/user-attachments/files/21511601/audit-test.log)

The relevant errors (as far as i can see):
```
vm-test-run-auditd> machine # [    3.917831] auditd[389]: Unable to set pidfile (No such file or directory)
vm-test-run-auditd> machine # [    3.940292] audisp-af_unix[398]: Couldn't open /var/run (No such file or directory)
vm-test-run-auditd> machine # [    3.948696] auditd[389]: plugin /nix/store/iv9g3v9fih8f02m3hiys1alw9jk9llva-audit-4.1.0-bin/bin/audisp-af_unix terminated unexpectedly
...
vm-test-run-auditd> machine # [    4.369361] auditd[389]: plugin /nix/store/iv9g3v9fih8f02m3hiys1alw9jk9llva-audit-4.1.0-bin/bin/audisp-af_unix terminated unexpectedly
vm-test-run-auditd> machine # [    4.371648] auditd[389]: plugin /nix/store/iv9g3v9fih8f02m3hiys1alw9jk9llva-audit-4.1.0-bin/bin/audisp-af_unix has exceeded max_restarts
```

So it seems auditd starts too early, and this is indeed a regression. Please fix.
