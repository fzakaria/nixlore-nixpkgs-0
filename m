From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/paperless: Fails on eml files/processing emails
Date: Sat, 01 Nov 2025 10:41:49 +0000
Message-ID: <457509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457509
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Paperless fails to process any eml files or emails in general. I saw this bug here https://github.com/NixOS/nixpkgs/issues/436513 , and hoped updating to unstable would resolve my own issues.

### Steps to reproduce

Upload eml file, or setup a inbox for scanning emails.

### Expected behaviour

It uplroads and converts to a PDF

### Screenshots

_No response_

### Relevant log output

```console
`gotenberg`


{"level":"error","ts":1761993392.8747563,"logger":"api","msg":"convert HTML to PDF: convert PDF(s): convert '/tmp/8c711965-483e-46a4-870c-4fcf91d67dfd/25c7cc0b-bce3-4d2c-8d90-e0f4fabd6c54/0035dd2d-c242-47a0-8e2d-a644a5bbdecc.pdf': convert PDF to '{PdfA:PDF/A-2b PdfUa:false}' with multi PDF engines: convert PDF to '{PdfA:PDF/A-2b PdfUa:false}' with LibreOffice: supervisor run task: convert to PDF: unix process error: wait for unix process: exit status 1","log_type":"access","trace":"b64c8c09-95ac-45fb-93ff-0bcb5971d671","remote_ip":"::1","host":"localhost:3000","uri":"/forms/chromium/convert/html","method":"POST","path":"/forms/chromium/convert/html","referer":"","user_agent":"gotenberg-client/0.12.0","status":500,"latency":252138614,"latency_human":"252.138614ms","bytes_in":14181,"bytes_out":21}


`tika`

INFO  [qtp1833973673-25] 10:36:32,555 org.apache.tika.server.core.resource.TikaResource /tika (text/html)
```

### Additional context

My configuration, I use impermanence. Unsure if that could cause issues.

```nix
  services.paperless = {
    enable = true;

    # for email/documents
    configureTika = true;

    settings = {
      PAPERLESS_URL = "https://${url}";

      PAPERLESS_ADMIN_USER = "eyJhb";
      PAPERLESS_OCR_LANGUAGE = "dan+eng";
    };

    passwordFile = config.secrets.files.paperlessPassword.file;
  };

  # persist paperless datadir
  environment.persistence.root.directories = [
    config.services.paperless.dataDir
  ];
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.43, NixOS, 25.11 (Xantusia), 25.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/eyjhb/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/eyjhb/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/eyjhb/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/eyjhb/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/sja6jggc51h6cgq6iqffrjykh2lx6hw1-lix-2.93.3/share`
 - nixpkgs: `/nix/store/7af1jdram1v7k77ay4zvmzl7al3y36v2-pkgs-unstable-patched`


Using rev 6a08e6bb4e46ff7fcbb53d409b253f6bad8a28ce of unstable.

### Notify maintainers

@SuperSandro2000 @erikarvstedt @Atemu 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/457509
