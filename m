From: "agowa" <agowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unifi: LinkageError occurred while loading main class com.ubnt.ace.Launcher
Date: Sun, 03 May 2026 09:04:04 +0000
Message-ID: <516063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516063
X-GitHub-Login: agowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

systemd service appears to reference incorrect version of java

```
Mai 03 10:52:46 PC-001 systemd[1]: unifi.service: Scheduled restart job, restart counter is at 4.
Mai 03 10:52:46 PC-001 systemd[1]: Starting UniFi controller daemon...
Mai 03 10:52:46 PC-001 java[38835]: Error: LinkageError occurred while loading main class com.ubnt.ace.Launcher
Mai 03 10:52:46 PC-001 java[38835]:         java.lang.UnsupportedClassVersionError: com/ubnt/ace/Launcher has been compiled by a more recent version of the Java Runtime (class file version 69.0), this version of the Java Runtime only recognizes class file versions up to 61.0
Mai 03 10:52:46 PC-001 systemd[1]: unifi.service: Main process exited, code=exited, status=1/FAILURE
Mai 03 10:52:46 PC-001 systemd[1]: unifi.service: Failed with result 'exit-code'.
Mai 03 10:52:46 PC-001 systemd[1]: Failed to start UniFi controller daemon.
```

### Steps to reproduce

1. Start out with NixOS 25.11
2. Add nixos-unstable channel in addition to the 25.11 one.
3. Try to get the unifi package from the unstable package to run on 25.11 by:
```
  services.unifi = {
    enable = true;
    openFirewall = true;
    initialJavaHeapSize = 4096;
    unifiPackage = nixos-unstable.pkgs.unifi; # nixos-25.11's unifi package is marked as insecure
  };
```

### Expected behaviour

pulls in correct version of the java runtime

### Screenshots

_No response_

### Relevant log output

```console
Mai 03 10:52:46 PC-001 systemd[1]: unifi.service: Scheduled restart job, restart counter is at 4.
Mai 03 10:52:46 PC-001 systemd[1]: Starting UniFi controller daemon...
Mai 03 10:52:46 PC-001 java[38835]: Error: LinkageError occurred while loading main class com.ubnt.ace.Launcher
Mai 03 10:52:46 PC-001 java[38835]:         java.lang.UnsupportedClassVersionError: com/ubnt/ace/Launcher has been compiled by a more recent version of the Java Runtime (class file version 69.0), this version of the Java Runtime only recognizes class file versions up to 61.0
Mai 03 10:52:46 PC-001 systemd[1]: unifi.service: Main process exited, code=exited, status=1/FAILURE
Mai 03 10:52:46 PC-001 systemd[1]: unifi.service: Failed with result 'exit-code'.
Mai 03 10:52:46 PC-001 systemd[1]: Failed to start UniFi controller daemon.
```

### Additional context

The `unifi.service` systemd unit references this java executable: `/nix/store/90jn2n91br5x3fx9h9d311y46r8v23w2-openjdk-headless-17.0.18+8/bin/java`

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.1, NixOS, 25.11 (Xantusia), 25.11.10031.755f5aa91337`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.4`
 - channels(root): `"nixos-25.11, nixos-25.05-25.05, nixos-25.11-25.11, nixos-unstable"`
 - nixpkgs: `/nix/store/pq5i4y66xhcpcb0xylryk5j501zmhyq0-nixos-25.11/nixos`

### Notify maintainers

@globin @Patryk27

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/516063
