From: "Dinth" <Dinth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/apparmor: causes `audit-rules-nixos.service` to fail
Date: Mon, 09 Feb 2026 07:41:31 +0000
Message-ID: <483085.c3869877506@nixpkgs.nixlore.dev>
In-Reply-To: <483085@nixpkgs.nixlore.dev>
References: <483085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483085#issuecomment-3869877506
X-GitHub-Login: Dinth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry for AI slop, but this is the issue report Sonnet generated for me:

Title: audit.rules file generation causes auditctl errors when loading control directives

Description:

Describe the bug
When enabling security.audit.enable = true, the generated audit rules file contains control directives (-D, -b, -f, -r) that cause auditctl to fail when loading the file with auditctl -R.

Steps To Reproduce
Enable audit in NixOS configuration:

text
security.audit = {
  enable = true;
  backlogLimit = 1024;
  failureMode = "printk";
  rateLimit = 0;
  rules = [
    "-w /etc/passwd -p wa -k identity"
  ];
};
Rebuild and boot the system

Check systemd service status: systemctl status audit-rules-nixos.service

Expected behavior
The audit rules should load successfully without errors.

Actual behavior
The service fails with:

text
Feb 09 07:20:28 hostname auditctl[22184]: There was an error in line 2 of /nix/store/...-audit.rules/audit.rules
Feb 09 07:20:28 hostname auditctl[22184]: No rules
The generated /nix/store/.../audit.rules file contains:

text
-D
-b 1024
-f 1
-r 0
-w /etc/passwd -p wa -k identity

-e 1
Root cause
The control directives (-D, -b, -f, -r, -e) are being written to the rules file, but auditctl -R <file> cannot process these directives from a file - they must be passed as command-line arguments. According to the auditctl(8) man page, only actual audit rules (watch rules and syscall rules) should be in the rules file.

Proposed solution
The control directives should be applied via command-line arguments to auditctl rather than being written to the rules file. The startup script should:

Clear rules: auditctl -D

Apply control parameters: auditctl -b <limit> -f <mode> -r <rate>

Load user rules from file: auditctl -R <rulesfile>

Enable auditing: auditctl -e <mode>

System information
NixOS version: 25.11

Affected module: nixos/modules/security/audit.nix
