From: "ismell" <ismell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/stirling-pdf: office-to-PDF conversion fails under the service's hardening
Date: Tue, 27 Oct 2026 04:06:56 +0000
Message-ID: <579507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579507
X-GitHub-Login: ismell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11) (also affects 26.05)

### Describe the bug

Every office-to-PDF conversion (`/api/v1/convert/file/pdf`: xlsx, docx, csv, txt, …) returns HTTP 500. Stirling-PDF runs `soffice` inside the `stirling-pdf.service` sandbox, and two of the module's hardening settings each stop LibreOffice:

1. **`ProcSubset = "pid"`**: LibreOffice's launcher exits unless `stat("/proc/version")` succeeds ([`start.c`](https://github.com/LibreOffice/core/blob/libreoffice-25.8.5.2/desktop/unx/source/start.c#L564)), and `ProcSubset = "pid"` hides that file.
2. **`SystemCallFilter = [ "~… @privileged … @chown" ]`**: once LibreOffice starts, `soffice.bin` calls `chown()` while saving its profile. It ignores a failure there ([`osl_replaceFile`](https://github.com/LibreOffice/core/blob/libreoffice-25.8.5.2/sal/osl/unx/file_misc.cxx#L590-L624)), but systemd's default action for a denied syscall kills the process with SIGSYS, so it exits 159.

(On a 26.05 channel that doesn't yet include #579324, conversion fails even earlier, in the libreoffice wrapper's `mkdir /run/user` (fixed on unstable by #572140). That bug is separate from this module.)

### Steps to reproduce

```nix
services.stirling-pdf = {
  enable = true;
  environment.SECURITY_ENABLELOGIN = false;
};
```

```console
$ printf 'Item,Amount\nWords,42\n' > t.csv
$ curl -fsS -F fileInput=@t.csv http://127.0.0.1:8080/api/v1/convert/file/pdf -o t.pdf
curl: (22) The requested URL returned error: 500
```

### Expected behaviour

The CSV is converted to a PDF.

### Relevant log output

With `ProcSubset = "pid"`:

```console
Running command: soffice -env:UserInstallation=file:///tmp/libreoffice_profile_…/ --headless --nologo --convert-to pdf --outdir /tmp/office2pdf_… /tmp/office2pdf_…/stirling-test.csv
ERROR: /proc not mounted - LibreOffice is unlikely to work well if at all
```

With that worked around, the seccomp filter kills the process (syscall 92 is `chown` on x86_64):

```console
Command process failed with exit code 159.
audit: type=1326 … comm="configmgrWriter" exe="/nix/store/…-libreoffice-25.8.5.2/lib/libreoffice/program/soffice.bin" sig=31 arch=c000003e syscall=92 compat=0 … code=0x80000000
```

### Additional context

Setting `ProcSubset = "all"` and making only the `@chown` group return EPERM makes conversions work. Other users' processes stay hidden (`ProtectProc = "invisible"`), and every other denied syscall still kills the process. I have a PR with that change plus a conversion check in `nixosTests.stirling-pdf`. The extended test fails on current unstable and passes with the change.

This report was drafted with Claude Code (Claude Opus 5.5). I reviewed it and reproduced the failures before posting.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.44, NixOS, 26.05 (Yarara), 26.05.7656.bf817068f9eb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-26.05-small"`
 - nixpkgs: `/nix/store/16k56l64byzsnqjpwjb9qrbbqrhck8vw-nixos-26.05-small/nixos`

The unstable reproduction is `nixosTests.stirling-pdf` (with the added conversion step) at nixos-unstable 3ec636362, run on this host.

### Notify maintainers

@DCsunset @timhae

---
GitHub: https://github.com/NixOS/nixpkgs/issues/579507
