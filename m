From: "nixpkgs-security-tracker" <nixpkgs-security-tracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Vulnerability_in_the_OpenSSH_GSSAPI_delta_included_in_various_L?= =?utf-8?q?inux_=E2=80=A6?=
Date: Fri, 13 Mar 2026 17:51:59 +0000
Message-ID: <499626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499626
X-GitHub-Login: nixpkgs-security-tracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [CVE-2026-3497](https://nvd.nist.gov/vuln/detail/CVE-2026-3497)
- [Nixpkgs security tracker issue](http://tracker.security.nixos.org/issues/NIXPKGS-2026-0627)

## Description

Vulnerability in the OpenSSH GSSAPI delta included in various Linux distributions. This vulnerability affects the GSSAPI patches added by various Linux distributions and does not affect the OpenSSH upstream project itself. The usage of sshpkt_disconnect() on an error, which does not terminate the process, allows an attacker to send an unexpected GSSAPI message type during the GSSAPI key exchange to the server, which will call the underlying function and continue the execution of the program without setting the related connection variables. As the variables are not initialized to NULL the code later accesses those uninitialized variables, accessing random memory, which could lead to undefined behavior. The recommended workaround is to use ssh_packet_disconnect() instead, which does terminate the process. The impact of the vulnerability depends heavily on the compiler flag hardening configuration.

Affected packages
- `openssh_gssapi` (10.2p1@nixos-25.11, 10.2p1@nixos-unstable)

## Additional comment
```
Patch and OSS Sec advisory: https://www.openwall.com/lists/oss-security/2026/03/12/3
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/499626
